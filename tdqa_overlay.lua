--[[
  TDQA Hub – overlay (chạy SAU hoặc TRƯỚC script farm, không sửa script gốc):
    loadstring(game:HttpGet("LINK_SCRIPT_GOC"))()
    loadstring(game:HttpGet("LINK_FILE_NAY"))()
  Việc làm: đổi chữ "redz hub" -> "TDQA Hub", tab "Discord" -> "Info", đổi logo tròn,
  thêm Dynamic Island + nhạc. Lỗi ở đây KHÔNG ảnh hưởng script farm.
]]
task.spawn(function()
pcall(function()
    if not game:IsLoaded() then game.Loaded:Wait() end
    local function roots()
        local r = {}
        pcall(function() if gethui then r[#r + 1] = gethui() end end)
        pcall(function() r[#r + 1] = game:GetService("CoreGui") end)
        pcall(function() r[#r + 1] = game:GetService("Players").LocalPlayer:FindFirstChildOfClass("PlayerGui") end)
        return r
    end
    local LOGO_ASSET = nil
    local function patch(d)
        pcall(function()
            if d:IsA("TextLabel") or d:IsA("TextButton") then
                local t = d.Text
                if type(t) ~= "string" then return end
                if string.find(t, "redz hub", 1, true) or string.find(t, "Redz Hub", 1, true) then d.Text = "TDQA Hub"
                elseif t == "skidded version" then d.Text = "Blox Fruits"
                elseif t == "Discord" then d.Text = "Info"
                elseif t == "DesplockHub | Community" then d.Text = "TDQA Hub"
                elseif t == "Join server to receive Update" then d.Text = "Welcome to TDQA Hub"
                end
            elseif d:IsA("ImageLabel") or d:IsA("ImageButton") then
                local im = tostring(d.Image)
                if LOGO_ASSET and (string.find(im, "15298567397", 1, true) or string.find(im, "131723242350068", 1, true)) then
                    d.Image = LOGO_ASSET
                    d.ScaleType = Enum.ScaleType.Crop
                    local c = d:FindFirstChildOfClass("UICorner") or Instance.new("UICorner", d)
                    c.CornerRadius = UDim.new(1, 0)
                    pcall(function()
                        local pc = d.Parent:FindFirstChildOfClass("UICorner")
                        if pc then pc.CornerRadius = UDim.new(1, 0) end
                    end)
                end
            end
        end)
    end
    local function scanAll()
        for _, r in ipairs(roots()) do
            for _, d in ipairs(r:GetDescendants()) do patch(d) end
        end
    end
    for _, r in ipairs(roots()) do
        pcall(function() r.DescendantAdded:Connect(function(d) task.defer(patch, d) end) end)
    end
    task.spawn(function() for _ = 1, 60 do scanAll() task.wait(1) end end)

    local CFG = {
        NAME = "TDQA Hub", MUSIC_ID = "8510130014912", MUSIC_VOLUME = 0.5, TOP = 4,
        ACCENT = Color3.fromRGB(86, 156, 255), ACCENT2 = Color3.fromRGB(150, 110, 255),
    }
    local TS = game:GetService("TweenService")
    local UIS = game:GetService("UserInputService")
    local RS = game:GetService("RunService")
    local function tw(o, t, p, st) pcall(function() TS:Create(o, TweenInfo.new(t, st or Enum.EasingStyle.Quint, Enum.EasingDirection.Out), p):Play() end) end
    local function mk(c, par, p) local i = Instance.new(c); for k, v in pairs(p) do i[k] = v end; i.Parent = par; return i end

    -- nhạc
    local sound = Instance.new("Sound")
    sound.Name = "TDQAMusic"; sound.Looped = true; sound.Volume = CFG.MUSIC_VOLUME
    sound.SoundId = "rbxassetid://" .. CFG.MUSIC_ID
    sound.Parent = game:GetService("SoundService")
    pcall(function() sound:Play() end)

    -- tìm cửa sổ redz theo tiêu đề
    local function findWindow()
        local roots = {}
        pcall(function() if gethui then roots[#roots + 1] = gethui() end end)
        pcall(function() roots[#roots + 1] = game:GetService("CoreGui") end)
        pcall(function() roots[#roots + 1] = game:GetService("Players").LocalPlayer:FindFirstChildOfClass("PlayerGui") end)
        for _, r in ipairs(roots) do
            for _, d in ipairs(r:GetDescendants()) do
                if (d:IsA("TextLabel") or d:IsA("TextButton")) and d.Text and string.find(d.Text, CFG.NAME, 1, true)
                    and not d:IsDescendantOf(game:GetService("SoundService")) and not string.find(d:GetFullName(), "TDQAIsland", 1, true) then
                    -- leo lên tới con trực tiếp của ScreenGui, nhưng chọn khung lớn nhất nhỏ hơn màn hình
                    local best, cur = nil, d
                    local vx = workspace.CurrentCamera.ViewportSize.X
                    while cur and cur.Parent and not cur:IsA("ScreenGui") do
                        if cur:IsA("GuiObject") and cur.AbsoluteSize.X >= 250 and cur.AbsoluteSize.X < vx * 0.98 then best = cur end
                        cur = cur.Parent
                    end
                    if best then return best end
                end
            end
        end
    end

    local gui = Instance.new("ScreenGui")
    gui.Name = "TDQAIsland"; gui.ResetOnSpawn = false; gui.IgnoreGuiInset = true; gui.DisplayOrder = 100
    gui.Parent = (gethui and gethui()) or game:GetService("CoreGui")

    local BIG, SMALL = UDim2.fromOffset(190, 38), UDim2.fromOffset(150, 34)
    local pill = mk("Frame", gui, {
        Name = "Pill", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, CFG.TOP),
        Size = UDim2.fromOffset(38, 38), BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0,
    })
    mk("UICorner", pill, {CornerRadius = UDim.new(0, 19)})
    mk("UIStroke", pill, {Color = Color3.fromRGB(70, 74, 86), Thickness = 1, Transparency = 0.55})

    -- logo tròn
    local logo = mk("Frame", pill, {Position = UDim2.fromOffset(6, 6), Size = UDim2.fromOffset(26, 26), BackgroundColor3 = Color3.fromRGB(25, 30, 45), BorderSizePixel = 0})
    mk("UICorner", logo, {CornerRadius = UDim.new(1, 0)})
    local ring = mk("UIStroke", logo, {Color = Color3.new(1, 1, 1), Thickness = 1.6})
    local rg = mk("UIGradient", ring, {Color = ColorSequence.new(CFG.ACCENT, CFG.ACCENT2)})
    pcall(function() TS:Create(rg, TweenInfo.new(3, Enum.EasingStyle.Linear, Enum.EasingDirection.In, -1), {Rotation = 360}):Play() end)
    local img = mk("ImageLabel", logo, {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, ScaleType = Enum.ScaleType.Crop, Image = ""})
    mk("UICorner", img, {CornerRadius = UDim.new(1, 0)})
    task.spawn(function()
        pcall(function()
            local f = "TDQA_logo.png"
            if not (isfile and isfile(f)) then writefile(f, game:HttpGet("https://i.ibb.co/9m3YWLyt/84919.png")) end
            LOGO_ASSET = getcustomasset(f)
            img.Image = LOGO_ASSET
            scanAll()
        end)
    end)

    local title = mk("TextLabel", pill, {
        Position = UDim2.fromOffset(42, 0), Size = UDim2.new(1, -110, 1, 0), BackgroundTransparency = 1,
        Text = CFG.NAME, Font = Enum.Font.GothamBold, TextSize = 14, TextColor3 = Color3.new(1, 1, 1),
        TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
    })
    local dot = mk("Frame", pill, {AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0), Size = UDim2.fromOffset(8, 8), BackgroundColor3 = Color3.fromRGB(70, 220, 130), BorderSizePixel = 0})
    mk("UICorner", dot, {CornerRadius = UDim.new(1, 0)})

    -- equalizer
    local eq = mk("Frame", pill, {AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -30, 0.5, 0), Size = UDim2.fromOffset(16, 14), BackgroundTransparency = 1})
    local bars = {}
    for k = 1, 4 do
        local b = mk("Frame", eq, {AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.fromOffset((k - 1) * 4.5, 7), Size = UDim2.fromOffset(2.5, 4), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0})
        mk("UICorner", b, {CornerRadius = UDim.new(0, 2)})
        mk("UIGradient", b, {Color = ColorSequence.new(CFG.ACCENT, CFG.ACCENT2), Rotation = 90})
        bars[k] = b
    end
    pcall(function()
        RS.Heartbeat:Connect(function()
            if not gui.Parent then return end
            local t, loud = os.clock(), 0.12
            if sound.IsPlaying then loud = math.clamp((sound.PlaybackLoudness or 200) / 380, 0.25, 1) end
            for k, b in ipairs(bars) do
                b.Size = UDim2.fromOffset(2.5, 3 + 10 * loud * (0.5 + 0.5 * math.sin(t * (5 + k * 2.1) + k * 1.7)))
            end
        end)
    end)

    -- mở đầu: viên tròn nhỏ bung ra
    task.delay(0.3, function() tw(pill, 0.8, {Size = BIG}, Enum.EasingStyle.Back) end)

    -- chạm: ẩn/hiện cửa sổ; kéo: di chuyển
    local win, shown = nil, true
    local btn = mk("TextButton", pill, {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = "", ZIndex = 10})
    local dragging, start, startPos, moved = false, nil, nil, false
    btn.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging, moved, start, startPos = true, false, i.Position, pill.Position
        end
    end)
    UIS.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
            local d = i.Position - start
            if d.Magnitude > 6 then moved = true end
            if moved then pill.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y) end
        end
    end)
    UIS.InputEnded:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) then
            dragging = false
            if not moved then
                win = (win and win.Parent) and win or findWindow()
                if win then
                    shown = not win.Visible
                    win.Visible = shown
                end
                pill.Size = UDim2.fromOffset(130, 30)
                tw(pill, 0.5, {Size = shown and BIG or SMALL}, Enum.EasingStyle.Back)
                tw(dot, 0.2, {BackgroundColor3 = shown and Color3.fromRGB(70, 220, 130) or Color3.fromRGB(90, 96, 108)})
            end
        end
    end)

end)
end)
