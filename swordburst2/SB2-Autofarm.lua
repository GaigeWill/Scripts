-- Swordburst 2 Autofarm - Linoria-style UI (self-contained, Volt-ready)
-- No external library loads; everything is inline so it can't break from dead URLs.

local Players = game:GetService("Players")
local UserInput = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer
local VirtualUser = game:GetService("VirtualUser")

----------------------------------------------------------------
-- CONFIG / STATE
----------------------------------------------------------------
local T = {
    KillAura = false,
    AttackRange = 14,
    AttackDelay = 0.35,
    AutoPickup = false,
    TargetOnly = "",     -- blank = all mobs
    HoverFarm = true,    -- float above mobs at safe height so they can't hit you
    HoverHeight = 9,     -- studs above the mob
    AttackDelay = 0.1,   -- fast attack rate (old kill-aura style rapid hits)
    WalkSpeed = 16,
    JumpPower = 50,
    ToggleKey = Enum.KeyCode.F,
}

-- forward-declared so UI callbacks (built before the function body below) can call it
local installRemoteHook
-- captured from your real manual swing: {token=..., data=...}; nil until you swing once
local lastCombatPayload

----------------------------------------------------------------
-- MOB LOGIC
----------------------------------------------------------------
local function getChar()
    local c = LocalPlayer.Character
    return c, c and c:FindFirstChild("HumanoidRootPart")
end

-- SB2 mobs are custom entities, NOT Humanoid characters (verified from game dump):
-- Model -> Entity folder -> IntValue "Health", StringValue "MobId", part "HumanoidRootPart"
local function isMob(model)
    if not model:IsA("Model") then return false end
    if Players:GetPlayerFromCharacter(model) then return false end
    local entity = model:FindFirstChild("Entity")
    if not entity then return false end
    local health = entity:FindFirstChild("Health")
    if not health then return false end
    local hp = health.Value
    if hp and hp <= 0 then return false end
    -- MobId string confirms it's an SB2 entity, not a player prop or NPC
    if not model:FindFirstChild("MobId") then return false end
    return true
end

local function findMobs(rootPos)
    local mobs = {}
    local roots = {}
    local mobsFolder = workspace:FindFirstChild("Mobs")
    if mobsFolder then
        table.insert(roots, mobsFolder)
    else
        table.insert(roots, workspace) -- fallback: scan everything
    end
    for _, root in ipairs(roots) do
        for _, d in ipairs(root:GetChildren()) do
            if isMob(d) then
                local hrp = d:FindFirstChild("HumanoidRootPart")
                if hrp and (T.TargetOnly == "" or d.Name:lower():find(T.TargetOnly:lower(), 1, true)) then
                    table.insert(mobs, {model = d, hrp = hrp, dist = (hrp.Position - rootPos).Magnitude})
                end
            end
        end
    end
    table.sort(mobs, function(a, b) return a.dist < b.dist end)
    return mobs
end

-- fire the game's own attack remote using your captured manual-swing payload
local function swingRemote(target)
    local ev = game:GetService("ReplicatedStorage"):FindFirstChild("Event")
    if not ev or not lastCombatPayload then return false end
    local payload = table.clone(lastCombatPayload.data)
    payload[2] = target.model -- swap in the mob we want dead
    ev:FireServer("Combat", lastCombatPayload.token, payload, nil)
    return true
end

local function swing(target)
    local char, hrp = getChar()
    if not hrp then return end
    if T.HoverFarm then
        -- hovering: aim straight down at the mob so the hitbox connects
        hrp.CFrame = CFrame.new(hrp.Position, target.hrp.Position)
    else
        hrp.CFrame = CFrame.lookAt(hrp.Position, Vector3.new(
            target.hrp.Position.X, hrp.Position.Y, target.hrp.Position.Z))
    end
    local ok = pcall(function()
        VirtualUser:CaptureController()
        VirtualUser:ClickButton1(Vector2.new())
    end)
    if not ok then
        local VIM = game:GetService("VirtualInputManager")
        VIM:SendMouseButtonEvent(0, 0, 0, true, game, 0)
        VIM:SendMouseButtonEvent(0, 0, 0, false, game, 0)
    end
end

local function pickupDrops(rootPos)
    local char, hrp = getChar()
    if not hrp then return end
    for _, d in ipairs(workspace:GetChildren()) do
        if d:IsA("BasePart") and (d.Name == "Col" or d.Name == "Drop") then
            if (d.Position - rootPos).Magnitude < 250 then
                hrp.CFrame = CFrame.new(d.Position + Vector3.new(0, 3, 0))
                task.wait(0.1)
            end
        end
    end
end

----------------------------------------------------------------
-- LINORIA-STYLE UI LIBRARY (inline)
----------------------------------------------------------------
local ACCENT   = Color3.fromRGB(126, 72, 224) -- linoria purple
local BACK     = Color3.fromRGB(22, 22, 22)
local SECTION  = Color3.fromRGB(28, 28, 28)
local ITEM     = Color3.fromRGB(35, 35, 35)
local STROKE   = Color3.fromRGB(55, 55, 55)
local TEXT     = Color3.fromRGB(235, 235, 235)
local DIMTEXT  = Color3.fromRGB(160, 160, 160)

local guiParent
pcall(function() guiParent = gethui and gethui() or nil end)
if not guiParent then
    local ok = pcall(function() guiParent = game:GetService("CoreGui") end)
    if not ok or not guiParent then
        pcall(function() guiParent = LocalPlayer:WaitForChild("PlayerGui") end)
    end
end

local Screen = Instance.new("ScreenGui")
Screen.Name = "SB2_Autofarm"
Screen.Parent = guiParent
Screen.ResetOnSpawn = false

-- topbar ------------------------------------------------------
local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(520, 340)
Main.Position = UDim2.fromOffset(40, 120)
Main.BackgroundColor3 = BACK
Main.BorderSizePixel = 0
Main.Active = true
Main.ClipsDescendants = true -- so minimize actually hides the body, not just shrinks the frame
Main.Parent = Screen
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 6)

local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 34)
TopBar.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
TopBar.BorderSizePixel = 0
TopBar.Parent = Main
Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0, 6)

local Title = Instance.new("TextLabel")
Title.BackgroundTransparency = 1
Title.Position = UDim2.fromOffset(12, 0)
Title.Size = UDim2.new(0, 300, 1, 0)
Title.Text = "swordburst 2 <font color='#7e48e0'>autofarm</font>"
Title.RichText = true
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.TextColor3 = TEXT
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14
Title.Parent = TopBar

-- minimize
local minState = false
local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.fromOffset(28, 20)
MinBtn.Position = UDim2.new(1, -66, 0.5, -10)
MinBtn.BackgroundColor3 = ITEM
MinBtn.Text = "-"
MinBtn.TextColor3 = DIMTEXT
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextSize = 14
MinBtn.Parent = TopBar
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 4)

local CloseBtn = MinBtn:Clone()
CloseBtn.Position = UDim2.new(1, -34, 0.5, -10)
CloseBtn.Text = "X"
CloseBtn.Parent = TopBar
CloseBtn.MouseButton1Click:Connect(function() Screen:Destroy() end)

MinBtn.MouseButton1Click:Connect(function()
    minState = not minState
    Main.Size = minState and UDim2.fromOffset(520, 34) or UDim2.fromOffset(520, 340)
end)

-- sidebar + content --------------------------------------------
local Sidebar = Instance.new("Frame")
Sidebar.Position = UDim2.fromOffset(0, 34)
Sidebar.Size = UDim2.new(0, 120, 1, -34)
Sidebar.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
Sidebar.BorderSizePixel = 0
Sidebar.Parent = Main
Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 6)

local Content = Instance.new("Frame")
Content.Position = UDim2.fromOffset(126, 42)
Content.Size = UDim2.new(1, -138, 1, -52)
Content.BackgroundTransparency = 1
Content.Parent = Main

local sideList = Instance.new("UIListLayout")
sideList.Padding = UDim.new(0, 2)
sideList.Parent = Sidebar

local tabButtons, tabPages = {}, {}

-- drag ---------------------------------------------------------
do
    local dragging, dragStart, startPos
    TopBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = Main.Position
        end
    end)
    UserInput.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local delta = input.Position - dragStart
            Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
    UserInput.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
    end)
end

-- builder helpers ----------------------------------------------
local function newTab(name)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -12, 0, 28)
    btn.BackgroundColor3 = Color3.fromRGB(24, 24, 24)
    btn.BorderSizePixel = 0
    btn.Text = "  " .. name
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.TextColor3 = DIMTEXT
    btn.Font = Enum.Font.GothamMedium
    btn.TextSize = 13
    btn.Parent = Sidebar
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)

    local page = Instance.new("ScrollingFrame")
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1
    page.ScrollBarThickness = 3
    page.CanvasSize = UDim2.new()
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    page.Visible = false
    page.Parent = Content
    local pl = Instance.new("UIListLayout")
    pl.Padding = UDim.new(0, 8)
    pl.Parent = page

    btn.MouseButton1Click:Connect(function()
        for _, t in ipairs(tabButtons) do t.btn.TextColor3 = DIMTEXT end
        for _, p in ipairs(tabPages) do p.Visible = false end
        btn.TextColor3 = TEXT
        page.Visible = true
    end)

    table.insert(tabButtons, {name = name, btn = btn})
    table.insert(tabPages, page)
    if #tabButtons == 1 then btn.TextColor3 = TEXT page.Visible = true end
    return page
end

local function newSection(page, title)
    local sec = Instance.new("Frame")
    sec.Size = UDim2.new(1, 0, 0, 0)
    sec.AutomaticSize = Enum.AutomaticSize.Y
    sec.BackgroundColor3 = SECTION
    sec.BorderSizePixel = 0
    sec.Parent = page
    Instance.new("UICorner", sec).CornerRadius = UDim.new(0, 5)

    local head = Instance.new("TextLabel")
    head.Size = UDim2.new(1, 0, 0, 26)
    head.BackgroundTransparency = 1
    head.Text = "  " .. title
    head.TextXAlignment = Enum.TextXAlignment.Left
    head.TextColor3 = ACCENT
    head.Font = Enum.Font.GothamBold
    head.TextSize = 13
    head.Parent = sec

    local list = Instance.new("UIListLayout")
    list.Padding = UDim.new(0, 4)
    list.Parent = sec

    local pad = Instance.new("UIPadding")
    pad.PaddingBottom = UDim.new(0, 8)
    pad.PaddingLeft = UDim.new(0, 8)
    pad.PaddingRight = UDim.new(0, 8)
    pad.Parent = sec

    return function(props, height)
        props.Size = UDim2.new(1, 0, 0, height or 34)
        props.Parent = sec
    end
end

local function addToggle(sec, text, default, callback)
    local row = Instance.new("TextButton")
    row.BackgroundColor3 = ITEM
    row.BorderSizePixel = 0
    row.Text = ""
    row.AutoButtonColor = false
    sec(row, 34)
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 4)

    local label = Instance.new("TextLabel")
    label.BackgroundTransparency = 1
    label.Position = UDim2.fromOffset(10, 0)
    label.Size = UDim2.new(1, -60, 1, 0)
    label.Text = text
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.TextColor3 = DIMTEXT
    label.Font = Enum.Font.Gotham
    label.TextSize = 13
    label.Parent = row

    local box = Instance.new("Frame")
    box.AnchorPoint = Vector2.new(1, 0.5)
    box.Position = UDim2.new(1, -10, 0.5, 0)
    box.Size = UDim2.fromOffset(34, 16)
    box.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    box.Parent = row
    Instance.new("UICorner", box).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.fromOffset(12, 12)
    knob.Position = UDim2.fromOffset(2, 2)
    knob.BackgroundColor3 = DIMTEXT
    knob.Parent = box
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local state = default or false
    local function render()
        TweenService:Create(knob, TweenInfo.new(0.15), {
            Position = state and UDim2.new(1, -14, 0, 2) or UDim2.fromOffset(2, 2),
            BackgroundColor3 = state and ACCENT or DIMTEXT,
        }):Play()
    end
    render()

    row.MouseButton1Click:Connect(function()
        state = not state
        render()
        callback(state)
    end)
    if default then callback(true) end
end

local function addSlider(sec, text, min, max, default, callback)
    local row = Instance.new("Frame")
    row.BackgroundColor3 = ITEM
    row.BorderSizePixel = 0
    sec(row, 54)
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 4)

    local label = Instance.new("TextLabel")
    label.BackgroundTransparency = 1
    label.Position = UDim2.fromOffset(10, 0)
    label.Size = UDim2.new(1, -20, 0, 22)
    label.Text = text .. ": " .. tostring(default)
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.TextColor3 = DIMTEXT
    label.Font = Enum.Font.Gotham
    label.TextSize = 13
    label.Parent = row

    local track = Instance.new("Frame")
    track.Position = UDim2.fromOffset(10, 24)
    track.Size = UDim2.new(1, -20, 0, 6)
    track.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    track.Parent = row
    Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

    local fill = Instance.new("Frame")
    fill.Size = UDim2.fromScale((default - min) / (max - min), 1)
    fill.BackgroundColor3 = ACCENT
    fill.Parent = track
    Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

    local dragging = false
    local function setFromX(x)
        local rel = math.clamp((x - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1)
        local val = math.floor(min + (max - min) * rel + 0.5)
        fill.Size = UDim2.fromScale(rel, 1)
        label.Text = text .. ": " .. val
        callback(val)
    end
    track.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            setFromX(input.Position.X)
        end
    end)
    UserInput.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            setFromX(input.Position.X)
        end
    end)
    UserInput.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
    end)
end

local function addTextbox(sec, text, placeholder, callback)
    local row = Instance.new("Frame")
    row.BackgroundColor3 = ITEM
    row.BorderSizePixel = 0
    sec(row, 54)
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 4)

    local label = Instance.new("TextLabel")
    label.BackgroundTransparency = 1
    label.Position = UDim2.fromOffset(10, 0)
    label.Size = UDim2.new(1, -20, 0, 22)
    label.Text = text
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.TextColor3 = DIMTEXT
    label.Font = Enum.Font.Gotham
    label.TextSize = 13
    label.Parent = row

    local box = Instance.new("TextBox")
    box.Position = UDim2.fromOffset(10, 24)
    box.Size = UDim2.new(1, -20, 0, 22)
    box.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    box.PlaceholderText = placeholder
    box.Text = ""
    box.TextColor3 = TEXT
    box.ClearTextOnFocus = false
    box.Font = Enum.Font.Gotham
    box.TextSize = 13
    box.Parent = row
    Instance.new("UICorner", box).CornerRadius = UDim.new(0, 4)
    box:GetPropertyChangedSignal("Text"):Connect(function() callback(box.Text) end)
end

local function addKeybind(sec, text, defaultKey, callback)
    local row = Instance.new("TextButton")
    row.BackgroundColor3 = ITEM
    row.BorderSizePixel = 0
    row.Text = ""
    row.AutoButtonColor = false
    sec(row, 32)
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 4)

    local label = Instance.new("TextLabel")
    label.BackgroundTransparency = 1
    label.Position = UDim2.fromOffset(10, 0)
    label.Size = UDim2.new(1, -100, 1, 0)
    label.Text = text
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.TextColor3 = DIMTEXT
    label.Font = Enum.Font.Gotham
    label.TextSize = 13
    label.Parent = row

    local btn = Instance.new("TextLabel")
    btn.AnchorPoint = Vector2.new(1, 0.5)
    btn.Position = UDim2.new(1, -10, 0.5, 0)
    btn.Size = UDim2.fromOffset(80, 20)
    btn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    btn.Text = defaultKey.Name
    btn.TextColor3 = TEXT
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 12
    btn.Parent = row
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)

    local listening = false
    row.MouseButton1Click:Connect(function() listening = true; btn.Text = "..." end)
    UserInput.InputBegan:Connect(function(input, processed)
        if listening and input.KeyCode ~= Enum.KeyCode.Unknown then
            listening = false
            T.ToggleKey = input.KeyCode
            btn.Text = input.KeyCode.Name
            callback(input.KeyCode)
        end
    end)
end

----------------------------------------------------------------
-- BUILD THE HUB
----------------------------------------------------------------
local combat = newTab("Combat")
local farmSec = newSection(combat, "Kill Aura")
addToggle(farmSec, "Kill Aura", false, function(v) T.KillAura = v end)
addToggle(farmSec, "Hover Farm (float above mobs)", true, function(v) T.HoverFarm = v end)
addSlider(farmSec, "Hover Height", 5, 20, 9, function(v) T.HoverHeight = v end)
addSlider(farmSec, "Attack Range", 5, 30, 14, function(v) T.AttackRange = v end)
addSlider(farmSec, "Attack Rate (s between hits)", 0.05, 0.5, 0.1, function(v) T.AttackDelay = v end)

local lootTab = newTab("Loot")
local lootSec = newSection(lootTab, "Drops")
addToggle(lootSec, "Auto Pickup Drops", false, function(v) T.AutoPickup = v end)

local targetSec = newSection(lootTab, "Targeting")
addTextbox(targetSec, "Farm Only (mob name)", "e.g. Ruin Boar (blank = all)", function(t) T.TargetOnly = t end)

local misc = newTab("Movement")
local moveSec = newSection(misc, "Character")
addSlider(moveSec, "Walk Speed", 16, 24, 16, function(v) T.WalkSpeed = v
    local _, hum = getChar(), LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.WalkSpeed = v end
end)
addSlider(moveSec, "Jump Power", 50, 200, 50, function(v) T.JumpPower = v
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.UseJumpPower = true; hum.JumpPower = v end
end)

local settings = newTab("Settings")
local setSec = newSection(settings, "Hotkeys")
local masterOn = false
addKeybind(setSec, "Toggle Farm", T.ToggleKey, function(key)
    -- key stored via T.ToggleKey in the keybind handler
end)

local dbgSec = newSection(settings, "Debug")
addToggle(dbgSec, "Remote Logger (prints to console)", false, function(v)
    T.RemoteLog = v
    if v then installRemoteHook() end
end)

-- remote logger: prints what the game sends to the server when you act manually
-- (assigned to the forward-declared local above, so the Debug toggle can call it)
local remoteHooked = false
installRemoteHook = function()
    if remoteHooked then return end
    remoteHooked = true

    -- serialize any value (tables, Instances, Vector3s) so we can see full payloads
    local function ser(v, depth)
        depth = depth or 0
        if depth > 4 then return "..." end
        local ty = typeof(v)
        if ty == "table" then
            local parts = {}
            for k, val in pairs(v) do
                parts[#parts+1] = tostring(k) .. "=" .. ser(val, depth + 1)
            end
            return "{" .. table.concat(parts, ", ") .. "}"
        elseif ty == "Instance" then
            return v.Name .. "(" .. v.ClassName .. ")"
        elseif ty == "Vector3" then
            return string.format("V3(%.1f,%.1f,%.1f)", v.X, v.Y, v.Z)
        elseif ty == "CFrame" then
            return "CF(" .. ser(v.Position, depth + 1) .. ")"
        elseif ty == "string" then
            -- show binary strings as hex so nothing prints as ?? marks
            local clean = true
            for i = 1, #v do
                local b = v:byte(i)
                if b < 32 or b > 126 then clean = false break end
            end
            if clean then return '"' .. v .. '"' end
            local hex = {}
            for i = 1, #v do hex[#hex+1] = string.format("%02X", v:byte(i)) end
            return "HEX(" .. table.concat(hex, " ") .. ")"
        else
            return tostring(v)
        end
    end

    pcall(function()
        local old
        old = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
            if T.RemoteLog then
                local m = getnamecallmethod()
                if (m == "FireServer" or m == "InvokeServer") and self.Name ~= "Function" then
                    local args = table.pack(...)
                    -- skip background noise (SpawnableTriggers polls every 5s)
                    if not (typeof(args[1]) == "string" and args[1] == "SpawnableTriggers") then
                        -- capture real Combat swings so the aura can replay them
                        if self.Name == "Event" and args[1] == "Combat"
                            and typeof(args[2]) == "table" and typeof(args[3]) == "table" then
                            lastCombatPayload = {token = args[2], data = args[3]}
                            print("[SB2] combat payload captured - remote attack armed")
                        end
                        local parts = {}
                        for i = 1, args.n do
                            parts[i] = ser(args[i])
                        end
                        print("[RemoteLog] " .. self.Name .. ": " .. table.concat(parts, " | "))
                    end
                end
            end
            return old(self, ...)
        end))
    end)
    print("[SB2] remote logger hook installed")
end

-- status readout (top right of hub): mobs found / nearest / errors
local Status = Instance.new("TextLabel")
Status.AnchorPoint = Vector2.new(1, 0)
Status.Position = UDim2.new(1, -8, 0, 40)
Status.Size = UDim2.fromOffset(340, 20)
Status.BackgroundTransparency = 1
Status.Text = "idle"
Status.TextXAlignment = Enum.TextXAlignment.Right
Status.TextColor3 = DIMTEXT
Status.Font = Enum.Font.Gotham
Status.TextSize = 12
Status.Parent = Screen

-- watermark (linoria-style, bottom right)
local Watermark = Instance.new("TextLabel")
Watermark.AnchorPoint = Vector2.new(1, 1)
Watermark.Position = UDim2.new(1, -8, 1, -8)
Watermark.Size = UDim2.fromOffset(180, 24)
Watermark.BackgroundColor3 = BACK
Watermark.BackgroundTransparency = 0.2
Watermark.Text = "  sb2 autofarm <font color='#7e48e0'>| linoria-style</font>"
Watermark.RichText = true
Watermark.TextXAlignment = Enum.TextXAlignment.Left
Watermark.TextColor3 = DIMTEXT
Watermark.Font = Enum.Font.Gotham
Watermark.TextSize = 12
Watermark.Parent = Screen
Instance.new("UICorner", Watermark).CornerRadius = UDim.new(0, 4)

----------------------------------------------------------------
-- MAIN LOOP + HOTKEY
----------------------------------------------------------------
-- keep character settings applied on respawn
LocalPlayer.CharacterAdded:Connect(function(char)
    local hum = char:WaitForChild("Humanoid")
    hum.WalkSpeed = T.WalkSpeed
    hum.UseJumpPower = true
    hum.JumpPower = T.JumpPower
end)

UserInput.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == T.ToggleKey then
        masterOn = not masterOn
        Watermark.Text = masterOn
            and "  sb2 autofarm <font color='#7e48e0'>| ON</font>"
            or  "  sb2 autofarm <font color='#7e48e0'>| OFF</font>"
    end
end)

task.spawn(function()
    while Screen.Parent do
        if masterOn then
            local ok, err = pcall(function()
                local char, hrp = getChar()
                if hrp then
                    local hum = char:FindFirstChildOfClass("Humanoid")
                    if hum then
                        hum.WalkSpeed = T.WalkSpeed
                        hum.UseJumpPower = true
                        hum.JumpPower = T.JumpPower
                    end
                    local mobs = findMobs(hrp.Position)
                    if #mobs > 0 then
                        local m = mobs[1]
                        if T.HoverFarm then
                            -- float above the mob, looking down at it: it can never reach us
                            hrp.CFrame = CFrame.new(m.hrp.Position + Vector3.new(0, T.HoverHeight, 0), m.hrp.Position)
                        end
                        -- recompute after reposition so we attack in the same tick we arrive
                        local liveDist = (m.hrp.Position - hrp.Position).Magnitude
                        if T.KillAura and liveDist <= T.AttackRange then
                            -- remote-based attack (needs one manual swing to capture payload),
                            -- falls back to synthetic clicks until then
                            if not swingRemote(m) then swing(m) end
                        end
                        Status.Text = string.format("mobs:%d  near:%s(%.0fst) %s [%s]", #mobs, m.model.Name, liveDist,
                            T.KillAura and "attacking" or "in range (aura off)",
                            lastCombatPayload and "remote" or "clicks - swing once by hand to arm")
                    elseif T.AutoPickup then
                        pickupDrops(hrp.Position)
                        Status.Text = "no mobs - picking up drops"
                    else
                        Status.Text = "no mobs in range"
                    end
                else
                    Status.Text = "no character"
                end
            end)
            if not ok then
                Status.Text = "err: " .. tostring(err):sub(1, 60)
                print("[SB2] loop error: " .. tostring(err))
            end
        else
            Status.Text = "off (press toggle key)"
        end
        -- jitter makes swing cadence look human instead of metronome-perfect
        task.wait(T.AttackDelay + math.random() * 0.08)
    end
end)

print("[SB2 Autofarm] v7 loaded - remote-based attack. Console MUST say v7.")
