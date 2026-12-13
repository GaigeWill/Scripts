-- MajesticModz'z SB2 Hub - v11
-- Repo: https://github.com/GaigeWill/Scripts

print("[MajesticModz SB2 Hub] v20 starting...")
local Players = game:GetService("Players")
local UserInput = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VirtualUser = game:GetService("VirtualUser")
local LocalPlayer = Players.LocalPlayer

----------------------------------------------------------------
-- CONFIG / STATE
----------------------------------------------------------------
local T = {
    KillAura = false,
    AttackRange = 14,
    AttackRate = 0.06,
    HitsPerSwing = 4,
    ComboCycle = true,   -- cycles the payload combo field for faster kills
    TargetOnly = "",
    HoverFarm = false,
    HoverHeight = 9,
    WalkSpeed = 16,
    JumpPower = 50,
    ToggleKey = Enum.KeyCode.F,
    RemoteLog = false,
    RGBOn = true,
    RGBSpeed = 1.5,
}

local masterOn = true
local installRemoteHook
local lastCombatPayload
local rgbKnobs = {}
local dropLog = {}     -- {time, name, rarity}
local dropLogUI = nil  -- set when Drop Log tab builds; function to redraw
local recentHits = {}  -- timestamps of our registered hits (hits/sec meter)

-- floor place IDs discovered from your portal travels (persisted in workspace)
local knownFloors = {}
local floorNames = {} -- id -> place display name ("F10: Transylvania" style)
local floorUI = nil
-- full official floor list (IDs verified from public SB2 script repos; SB2 has no Floor 6)
local FLOOR_ORDER = {
    {id = 542351431, label = "Floor 1"},
    {id = 548231754, label = "Floor 2"},
    {id = 555980327, label = "Floor 3"},
    {id = 572487908, label = "Floor 4"},
    {id = 580239979, label = "Floor 5"},
    {id = 566212942, label = "Floor 6 - Helmfirth (town)"},
    {id = 582198062, label = "Floor 7"},
    {id = 548878321, label = "Floor 8"},
    {id = 573267292, label = "Floor 9"},
    {id = 2659143505, label = "Floor 10"},
    {id = 5287433115, label = "Floor 11"},
    {id = 6144637080, label = "Floor 12"},
    {id = 11331145451, label = "Halloween Event"},
}
for _, f in ipairs(FLOOR_ORDER) do knownFloors[f.id] = true end
local function loadFloors()
    pcall(function()
        if isfile("SB2Floors.txt") then
            for line in readfile("SB2Floors.txt"):gmatch("[^\r\n]+") do
                local id, name = line:match("^(%d+)%|?(.*)$")
                knownFloors[tonumber(id)] = true
                if name and name ~= "" then floorNames[tonumber(id)] = name end
            end
        end
    end)
end
local function saveFloors()
    pcall(function()
        local lines = {}
        for id in pairs(knownFloors) do
            lines[#lines+1] = tostring(id) .. "|" .. (floorNames[id] or "")
        end
        writefile("SB2Floors.txt", table.concat(lines, "\n"))
    end)
end
local function fetchFloorName(id)
    if floorNames[id] then return end
    task.spawn(function()
        local ok, info = pcall(function()
            return game:GetService("MarketplaceService"):GetProductInfo(id)
        end)
        if ok and info and info.Name then
            floorNames[id] = info.Name
            saveFloors()
            if floorUI then floorUI() end
        end
    end)
end
local function recordFloor(id)
    if type(id) == "number" and not knownFloors[id] then
        knownFloors[id] = true
        saveFloors()
        fetchFloorName(id)
        if floorUI then floorUI() end
        print("[SB2] floor place ID discovered: " .. id)
    end
end
loadFloors()
recordFloor(game.PlaceId) -- the floor we're standing on counts as known
for id in pairs(knownFloors) do fetchFloorName(id) end

----------------------------------------------------------------
-- MOB LOGIC
----------------------------------------------------------------
local function getChar()
    local c = LocalPlayer.Character
    return c, c and c:FindFirstChild("HumanoidRootPart")
end

local function mobHealth(model)
    local entity = model:FindFirstChild("Entity")
    local h = entity and entity:FindFirstChild("Health")
    return h and h.Value or 0
end

local function isMob(model)
    if not model:IsA("Model") then return false end
    if Players:GetPlayerFromCharacter(model) then return false end
    local entity = model:FindFirstChild("Entity")
    if not entity or not entity:FindFirstChild("Health") then return false end
    if not model:FindFirstChild("MobId") then return false end
    return mobHealth(model) > 0
end

local function listMobs()
    local mobsFolder = workspace:FindFirstChild("Mobs")
    return mobsFolder and mobsFolder:GetChildren() or {}
end

-- respectTarget: true = only the selected mob type (hover target);
-- false = ALL mobs (the kill aura hits everything in range regardless of selection)
local function findMobs(rootPos, respectTarget)
    local mobs = {}
    for _, d in ipairs(listMobs()) do
        if isMob(d) then
            local hrp = d:FindFirstChild("HumanoidRootPart")
            if hrp and (not respectTarget or T.TargetOnly == "" or d.Name == T.TargetOnly) then
                table.insert(mobs, {model = d, hrp = hrp, dist = (hrp.Position - rootPos).Magnitude})
            end
        end
    end
    table.sort(mobs, function(a, b) return a.dist < b.dist end)
    return mobs
end

local currentTarget = nil
local function pickTarget(hrp)
    if currentTarget then
        if isMob(currentTarget.model) and currentTarget.model.Parent then
            currentTarget.dist = (currentTarget.hrp.Position - hrp.Position).Magnitude
            return currentTarget
        end
        currentTarget = nil
    end
    local mobs = findMobs(hrp.Position, true)
    if #mobs > 0 then
        currentTarget = mobs[1]
        return currentTarget
    end
    return nil
end

----------------------------------------------------------------
-- ATTACKS
----------------------------------------------------------------
local comboCounter = 0
local function swingRemote(target)
    local ev = ReplicatedStorage:FindFirstChild("Event")
    if not ev or not lastCombatPayload then return false end
    local payload = table.clone(lastCombatPayload.data)
    payload[2] = target.model
    if T.ComboCycle and payload[4] ~= nil then
        -- field 4 is the STRING "2" in real swings (verified by capture):
        -- cycle it as strings 1..3 like real combos; a frozen value throttles damage
        comboCounter = comboCounter + 1
        payload[4] = tostring(((comboCounter - 1) % 3) + 1)
    end
    ev:FireServer("Combat", lastCombatPayload.token, payload, nil)
    return true
end

local function swing(target)
    local char, hrp = getChar()
    if not hrp then return end
    hrp.CFrame = CFrame.lookAt(hrp.Position, Vector3.new(
        target.hrp.Position.X, hrp.Position.Y, target.hrp.Position.Z))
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

local lastArmAttempt = 0
local function trySelfArm()
    if lastCombatPayload then return true end
    local now = os.clock()
    if now - lastArmAttempt < 0.75 then return false end
    lastArmAttempt = now
    local char = LocalPlayer.Character
    local tool = char and char:FindFirstChildOfClass("Tool")
    if tool then
        pcall(function() tool:Activate() end)
    end
    return lastCombatPayload ~= nil
end

----------------------------------------------------------------
-- MOB INFO (selector + boss list)
----------------------------------------------------------------
local function collectMobInfo()
    local info, order = {}, {}
    for _, m in ipairs(listMobs()) do
        local entity = m:FindFirstChild("Entity")
        if entity and entity:FindFirstChild("Health") then
            if not info[m.Name] then
                info[m.Name] = {}
                table.insert(order, m.Name)
            end
            local rec = info[m.Name]
            local diff = entity:FindFirstChild("Difficulty")
            if diff and diff.Value ~= "" then rec.difficulty = diff.Value end
            local drops = entity:FindFirstChild("Drops")
            if drops then
                rec.drops = rec.drops or {}
                for _, d in ipairs(drops:GetChildren()) do
                    if d:IsA("StringValue") then
                        table.insert(rec.drops, d.Value ~= "" and d.Value or d.Name)
                    else
                        table.insert(rec.drops, d.Name)
                    end
                end
            end
        end
    end
    return info, order
end

-- bosses carry NO difficulty tag (verified: "Mortis the Flaming Sear difficulty=nil");
-- regular mobs carry tier tags like Easy. So: no tag (or boss-ish name) = boss.
local function isBossRecord(rec, name)
    if name:lower():find("boss", 1, true) then return true end
    return rec.difficulty == nil or rec.difficulty == ""
end

----------------------------------------------------------------
-- UI LIBRARY
----------------------------------------------------------------
local BACK     = Color3.fromRGB(22, 22, 22)
local SECTION  = Color3.fromRGB(28, 28, 28)
local ITEM     = Color3.fromRGB(35, 35, 35)
local ACCENT   = Color3.fromRGB(126, 72, 224)
local TEXT     = Color3.fromRGB(235, 235, 235)
local DIMTEXT  = Color3.fromRGB(160, 160, 160)

local guiParent
pcall(function() guiParent = gethui and gethui() or nil end)
if not guiParent then
    local ok = pcall(function() guiParent = game:GetService("CoreGui") end)
    if not ok or not guiParent then
        guiParent = LocalPlayer:WaitForChild("PlayerGui")
    end
end

local Screen = Instance.new("ScreenGui")
Screen.Name = "SB2_Autofarm"
Screen.Parent = guiParent
Screen.ResetOnSpawn = false

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(520, 420)
Main.Position = UDim2.fromOffset(40, 100)
Main.BackgroundColor3 = BACK
Main.BorderSizePixel = 0
Main.Active = true
Main.ClipsDescendants = true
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
Title.Size = UDim2.new(0, 320, 1, 0)
Title.Text = "MajesticModz'z SB2 Hub"
Title.RichText = true
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.TextColor3 = TEXT
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14
Title.Parent = TopBar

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
    Main.Size = minState and UDim2.fromOffset(520, 34) or UDim2.fromOffset(520, 420)
end)

local Sidebar = Instance.new("Frame")
Sidebar.Position = UDim2.fromOffset(0, 34)
Sidebar.Size = UDim2.new(0, 100, 1, -34)
Sidebar.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
Sidebar.BorderSizePixel = 0
Sidebar.Parent = Main
Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 6)

local Content = Instance.new("Frame")
Content.Position = UDim2.fromOffset(106, 42)
Content.Size = UDim2.new(1, -118, 1, -52)
Content.BackgroundTransparency = 1
Content.Parent = Main

local sideList = Instance.new("UIListLayout")
sideList.Padding = UDim.new(0, 2)
sideList.Parent = Sidebar

local tabButtons, tabPages = {}, {}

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
        }):Play()
        if not state then
            knob.BackgroundColor3 = DIMTEXT
        end
    end
    render()
    table.insert(rgbKnobs, {knob = knob, getState = function() return state end})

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
-- REMOTE HOOK (combat capture + drop log + floor teleport logging)
----------------------------------------------------------------
local RARITIES = {
    common = "Common", uncommon = "Uncommon", rare = "Rare", epic = "Epic",
    legendary = "Legendary", mythic = "Mythic", unique = "Unique", exotic = "Exotic",
    uncommonly = nil,
}
local NON_NAMES = { ["loot"] = true, ["drop"] = true, ["drops"] = true, ["item"] = true, ["items"] = true, ["reward"] = true }

local lastDropSig, lastDropTime = "", 0
local function recordDrop(name, rarity)
    if not name or name == "" then return end
    -- dedupe: the same drop can be seen by multiple watchers within moments
    local sig = tostring(name) .. "|" .. tostring(rarity)
    local now = os.clock()
    if sig == lastDropSig and now - lastDropTime < 3 then return end
    lastDropSig, lastDropTime = sig, now
    table.insert(dropLog, 1, {
        time = os.date("%H:%M:%S"),
        name = name,
        rarity = rarity or "?",
    })
    if #dropLog > 100 then table.remove(dropLog) end
    if dropLogUI then dropLogUI() end
    print("[DropLog] " .. tostring(rarity) .. " - " .. tostring(name))
end

local function parseDropArgs(v, depth)
    depth = depth or 0
    if depth > 5 then return end
    local ty = typeof(v)
    if ty == "table" then
        -- direct field style: {Name=..., Rarity=...} or {Item=..., Rarity=...}
        local name = v.Name or v.name or v.Item or v.item
        local rarity = v.Rarity or v.rarity
        if typeof(name) == "string" and typeof(rarity) == "string" then
            recordDrop(name, rarity)
            return
        end
        -- array style: {"Loot", "Epic Sword", "Epic"} etc.
        local foundName, foundRarity
        for _, val in pairs(v) do
            if typeof(val) == "string" then
                local low = val:lower()
                if RARITIES[low] then
                    foundRarity = RARITIES[low]
                elseif not NON_NAMES[low] and #low > 2 and not low:find(" ", 1, true) then
                    if not foundName then foundName = val end
                end
            elseif typeof(val) == "table" then
                parseDropArgs(val, depth + 1)
            end
        end
        if foundName and foundRarity then
            recordDrop(foundName, foundRarity)
        end
    elseif ty == "Instance" then
        if v:IsA("Tool") or v:IsA("ModuleScript") then return end
    end
end

local remoteHooked = false
installRemoteHook = function()
    if remoteHooked then return end
    remoteHooked = true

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
        elseif ty == "string" then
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

    -- outgoing (client -> server): combat capture + logging + floor teleport detection
    -- NOTE: cache TeleportService OUTSIDE the hook - calling GetService inside a
    -- namecall hook recurses infinitely (GetService is itself a namecall) and crashes
    local TeleportService = game:GetService("TeleportService")
    pcall(function()
        local old
        old = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
            local m = getnamecallmethod()
            if self == TeleportService and (m == "Teleport" or m == "TeleportToPlaceInstance") then
                print("[SB2] FLOOR TELEPORT to place: " .. tostring((...)))
                return old(self, ...)
            end
            if m == "FireServer" or m == "InvokeServer" then
                local args = table.pack(...)
                -- auto-record floor IDs whenever the game teleports you between floors
                if m == "InvokeServer" and self.Name == "Function"
                    and typeof(args[1]) == "string" and args[1] == "Teleport"
                    and type(args[2]) == "number" then
                    recordFloor(args[2])
                end
                if not (typeof(args[1]) == "string" and args[1] == "SpawnableTriggers") then
                    if self.Name == "Event" and args[1] == "Combat"
                        and typeof(args[2]) == "table" and typeof(args[3]) == "table" then
                        lastCombatPayload = {token = args[2], data = args[3]}
                    end
                    if T.RemoteLog then
                        local parts = {}
                        for i = 1, args.n do
                            parts[i] = ser(args[i])
                        end
                        print("[RemoteLog] " .. self.Name .. ": " .. table.concat(parts, " | "))
                    end
                end
            end
            local results = table.pack(old(self, ...))
            -- log what InvokeServer RETURNS (drops may ride the Function remote)
            if T.RemoteLog and m == "InvokeServer" and self.Name == "Function" then
                local parts = {}
                for i = 1, results.n do
                    parts[i] = ser(results[i])
                end
                print("[RemoteLog RET] " .. table.concat(parts, " | "))
            end
            return table.unpack(results, 1, results.n)
        end))
    end)

    -- GUI notification watcher: drops don't ride the remotes (verified by capture),
    -- so watch new TextLabels in PlayerGui for rarity keywords
    task.delay(2, function()
        pcall(function()
            local pg = LocalPlayer:WaitForChild("PlayerGui")
            local lastText, lastTime = "", 0
            pg.DescendantAdded:Connect(function(d)
                if not (d:IsA("TextLabel") or d:IsA("TextButton")) then return end
                local txt = d.Text
                if type(txt) ~= "string" or #txt < 3 then return end
                if T.RemoteLog then print("[GuiLog] " .. txt:sub(1, 150)) end
                local low = txt:lower()
                for r in pairs(RARITIES) do
                    if low:find(r, 1, true) then
                        local now = os.clock()
                        if not (txt == lastText and now - lastTime < 1) then
                            lastText, lastTime = txt, now
                            recordDrop(txt, RARITIES[r])
                        end
                        break
                    end
                end
            end)
        end)
    end)

    -- incoming (server -> client): drop log detection (deferred 2s to rule out load-order crashes)
    task.delay(2, function()
    pcall(function()
        local ev = ReplicatedStorage:FindFirstChild("Event")
        if ev then
            ev.OnClientEvent:Connect(function(...)
                local args = table.pack(...)
                -- hits/sec meter: count Combat Hit events where WE are the attacker
                if typeof(args[1]) == "string" and args[1] == "Graphics" and typeof(args[2]) == "table" then
                    local hit = args[2]
                    if hit[1] == "Combat Hit" and typeof(hit[2]) == "table"
                        and hit[2].EntityA == LocalPlayer.Character then
                        recentHits[#recentHits + 1] = os.clock()
                    end
                end
                for i = 1, args.n do
                    local a = args[i]
                    if typeof(a) == "table" then
                        parseDropArgs(a)
                    end
                end
                if T.RemoteLog then
                    local parts = {}
                    for i = 1, args.n do
                        parts[i] = ser(args[i])
                    end
                    print("[RemoteLog IN] " .. table.concat(parts, " | "))
                end
            end)
        end
    end)
    end)
end
pcall(installRemoteHook)
print("[v20] remote hook ok")

-- status readout
local Status = Instance.new("TextLabel")
Status.AnchorPoint = Vector2.new(1, 0)
Status.Position = UDim2.new(1, -8, 0, 40)
Status.Size = UDim2.fromOffset(420, 20)
Status.BackgroundTransparency = 1
Status.Text = "idle"
Status.TextXAlignment = Enum.TextXAlignment.Right
Status.TextColor3 = DIMTEXT
Status.Font = Enum.Font.Gotham
Status.TextSize = 12
Status.Parent = Screen

-- watermark
local Watermark = Instance.new("TextLabel")
Watermark.AnchorPoint = Vector2.new(1, 1)
Watermark.Position = UDim2.new(1, -8, 1, -8)
Watermark.Size = UDim2.fromOffset(220, 24)
Watermark.BackgroundColor3 = BACK
Watermark.BackgroundTransparency = 0.2
Watermark.Text = "  MajesticModz'z SB2 Hub <font color='#7e48e0'>| ON</font>"
Watermark.RichText = true
Watermark.TextXAlignment = Enum.TextXAlignment.Left
Watermark.TextColor3 = DIMTEXT
Watermark.Font = Enum.Font.Gotham
Watermark.TextSize = 12
Watermark.Parent = Screen
Instance.new("UICorner", Watermark).CornerRadius = UDim.new(0, 4)

----------------------------------------------------------------
-- BUILD THE HUB
----------------------------------------------------------------
local main = newTab("Main")

local farmSec = newSection(main, "Kill Aura")
addToggle(farmSec, "Kill Aura", false, function(v) T.KillAura = v; currentTarget = nil end)
addToggle(farmSec, "Hover Farm (float above mobs)", false, function(v) T.HoverFarm = v end)
addSlider(farmSec, "Hover Height", 5, 20, 9, function(v) T.HoverHeight = v end)
addSlider(farmSec, "Attack Range", 5, 30, 14, function(v) T.AttackRange = v end)
addSlider(farmSec, "Attack Rate (s)", 0.03, 0.5, 0.06, function(v) T.AttackRate = v end)
addSlider(farmSec, "Hits Per Swing", 1, 10, 4, function(v) T.HitsPerSwing = v end)
addToggle(farmSec, "Combo Cycle (faster kills)", true, function(v) T.ComboCycle = v; comboCounter = 0 end)

-- mob selector (refresh button lives OUTSIDE the rebuilt list so it can't destroy itself)
local lootSec = newSection(main, "Mob Selector (this server)")
local selectorButtons = {}
local function refreshMobList()
    for _, b in ipairs(selectorButtons) do b:Destroy() end
    selectorButtons = {}
    local info, order = collectMobInfo()
    local all = Instance.new("TextButton")
    all.BackgroundColor3 = T.TargetOnly == "" and ACCENT or ITEM
    all.BorderSizePixel = 0
    all.Text = "  All mobs (no filter)"
    all.TextXAlignment = Enum.TextXAlignment.Left
    all.TextColor3 = TEXT
    all.Font = Enum.Font.Gotham
    all.TextSize = 12
    lootSec(all, 28)
    Instance.new("UICorner", all).CornerRadius = UDim.new(0, 4)
    all.MouseButton1Click:Connect(function()
        T.TargetOnly = ""
        currentTarget = nil
        refreshMobList()
    end)
    table.insert(selectorButtons, all)
    for _, name in ipairs(order) do
        local rec = info[name]
        local dropText = ""
        if rec.drops and #rec.drops > 0 then
            local names = {}
            for i = 1, math.min(#rec.drops, 3) do names[#names+1] = rec.drops[i] end
            dropText = "  |  " .. table.concat(names, ", ")
            if #rec.drops > 3 then dropText = dropText .. " +" .. (#rec.drops - 3) end
        end
        local diff = rec.difficulty and ("  [" .. rec.difficulty .. "]") or ""
        local btn = Instance.new("TextButton")
        btn.BackgroundColor3 = T.TargetOnly == name and ACCENT or ITEM
        btn.BorderSizePixel = 0
        btn.Text = "  " .. name .. diff .. dropText
        btn.TextXAlignment = Enum.TextXAlignment.Left
        btn.TextColor3 = TEXT
        btn.Font = Enum.Font.Gotham
        btn.TextSize = 12
        btn.TextTruncate = Enum.TextTruncate.AtEnd
        lootSec(btn, 28)
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)
        btn.MouseButton1Click:Connect(function()
            -- clicking the selected mob again clears back to all mobs
            if T.TargetOnly == name then
                T.TargetOnly = ""
            else
                T.TargetOnly = name
            end
            currentTarget = nil
            refreshMobList()
        end)
        table.insert(selectorButtons, btn)
    end
    if #order == 0 then
        local none = Instance.new("TextLabel")
        none.BackgroundTransparency = 1
        none.Text = "  no mobs found yet - they may still be loading"
        none.TextXAlignment = Enum.TextXAlignment.Left
        none.TextColor3 = DIMTEXT
        none.Font = Enum.Font.Gotham
        none.TextSize = 12
        lootSec(none, 20)
        table.insert(selectorButtons, none)
    end
end
do
    local refresh = Instance.new("TextButton")
    refresh.BackgroundColor3 = ITEM
    refresh.BorderSizePixel = 0
    refresh.Text = "  Refresh mob list"
    refresh.TextXAlignment = Enum.TextXAlignment.Left
    refresh.TextColor3 = TEXT
    refresh.Font = Enum.Font.Gotham
    refresh.TextSize = 12
    lootSec(refresh, 28)
    Instance.new("UICorner", refresh).CornerRadius = UDim.new(0, 4)
    refresh.MouseButton1Click:Connect(refreshMobList)
end
refreshMobList()

-- TELEPORT TAB: bosses + map portals
local tpTab = newTab("Teleport")
local bossSec = newSection(tpTab, "Bosses & Mini Bosses (teleport to)")
local bossButtons = {}
local function refreshBossList()
    for _, b in ipairs(bossButtons) do b:Destroy() end
    bossButtons = {}
    local info = collectMobInfo()
    local entries = {}
    for name, rec in pairs(info) do
        if isBossRecord(rec, name) then
            table.insert(entries, {name = name, hp = nil})
        end
    end
    -- health for display
    for _, m in ipairs(listMobs()) do
        for _, e in ipairs(entries) do
            if e.name == m.Name then e.hp = mobHealth(m) end
        end
    end
    table.sort(entries, function(a, b) return (a.hp or 0) > (b.hp or 0) end)
    local found = 0
    for i, e in ipairs(entries) do
        if i > 12 then break end
        found = found + 1
        local btn = Instance.new("TextButton")
        btn.BackgroundColor3 = ITEM
        btn.BorderSizePixel = 0
        btn.Text = string.format("  Go to  %s  (%s hp)", e.name, tostring(e.hp))
        btn.TextXAlignment = Enum.TextXAlignment.Left
        btn.TextColor3 = TEXT
        btn.Font = Enum.Font.Gotham
        btn.TextSize = 12
        btn.TextTruncate = Enum.TextTruncate.AtEnd
        bossSec(btn, 28)
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)
        btn.MouseButton1Click:Connect(function()
            for _, m in ipairs(listMobs()) do
                if m.Name == e.name and m:FindFirstChild("HumanoidRootPart") then
                    local char, hrp = getChar()
                    if hrp then
                        hrp.CFrame = CFrame.new(
                            m.HumanoidRootPart.Position + Vector3.new(0, T.HoverHeight, 0),
                            m.HumanoidRootPart.Position)
                        T.TargetOnly = e.name
                        currentTarget = nil
                        refreshMobList()
                    end
                    return
                end
            end
            Status.Text = "no live " .. e.name .. " found"
        end)
        table.insert(bossButtons, btn)
    end
    if found == 0 then
        local none = Instance.new("TextLabel")
        none.BackgroundTransparency = 1
        none.Text = "  no mobs on this floor yet"
        none.TextXAlignment = Enum.TextXAlignment.Left
        none.TextColor3 = DIMTEXT
        none.Font = Enum.Font.Gotham
        none.TextSize = 12
        bossSec(none, 20)
        table.insert(bossButtons, none)
    end
end
refreshBossList()

-- map portals: the game's TeleportSystem models (touch parts around the map)
local portalSec = newSection(tpTab, "Portals on this floor")
local portalButtons = {}
local function refreshPortalList()
    for _, b in ipairs(portalButtons) do b:Destroy() end
    portalButtons = {}
    local char, hrp = getChar()
    local portals = {}
    for _, d in ipairs(workspace:GetDescendants()) do
        if d:IsA("Model") and d.Name == "TeleportSystem" then
            local targetPart
            for _, c in ipairs(d:GetChildren()) do
                if c:IsA("BasePart") then
                    -- prefer the part with the TeleportSound (the actual pad)
                    if c:FindFirstChild("TeleportSound") then targetPart = c break end
                    targetPart = targetPart or c
                end
            end
            if targetPart then
                table.insert(portals, {part = targetPart, label = "?"})
            end
        end
    end
    -- ASpawn markers are empty models with no position, so the nearest LIVING MOB
    -- is the only positional landmark: label portals by the mob region they sit in
    local labelCounts = {}
    for _, p in ipairs(portals) do
        local best, bestDist = nil, math.huge
        for _, m in ipairs(listMobs()) do
            local mHrp = m:FindFirstChild("HumanoidRootPart")
            if mHrp then
                local dist = (p.part.Position - mHrp.Position).Magnitude
                if dist < bestDist then bestDist, best = dist, m.Name end
            end
        end
        if best then
            labelCounts[best] = (labelCounts[best] or 0) + 1
            p.label = best .. " area"
            if labelCounts[best] > 1 then p.label = p.label .. " #" .. labelCounts[best] end
        else
            p.label = "Unknown area"
        end
        p.dist = hrp and (p.part.Position - hrp.Position).Magnitude or 0
    end
    table.sort(portals, function(a, b) return a.dist < b.dist end)
    if #portals == 0 then
        local none = Instance.new("TextLabel")
        none.BackgroundTransparency = 1
        none.Text = "  no portals found on this floor"
        none.TextXAlignment = Enum.TextXAlignment.Left
        none.TextColor3 = DIMTEXT
        none.Font = Enum.Font.Gotham
        none.TextSize = 12
        portalSec(none, 20)
        table.insert(portalButtons, none)
        return
    end
    for i, p in ipairs(portals) do
        if i > 20 then break end
        local btn = Instance.new("TextButton")
        btn.BackgroundColor3 = ITEM
        btn.BorderSizePixel = 0
        btn.Text = string.format("  Go to portal near %s (%d studs)", p.label, p.dist)
        btn.TextXAlignment = Enum.TextXAlignment.Left
        btn.TextColor3 = TEXT
        btn.Font = Enum.Font.Gotham
        btn.TextSize = 12
        btn.TextTruncate = Enum.TextTruncate.AtEnd
        portalSec(btn, 28)
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)
        btn.MouseButton1Click:Connect(function()
            local c2, h2 = getChar()
            if h2 and p.part.Parent then
                h2.CFrame = CFrame.new(p.part.Position + Vector3.new(0, 5, 0))
                Status.Text = "teleported to portal near " .. p.label
            end
        end)
        table.insert(portalButtons, btn)
    end
end
refreshPortalList()

-- FLOOR TRAVEL: Function:InvokeServer("Teleport", placeId) - verified by capture
local floorSec = newSection(tpTab, "Floor Travel")
do
    local cur = Instance.new("TextLabel")
    cur.BackgroundTransparency = 1
    cur.Text = "  current place: " .. game.PlaceId
    cur.TextXAlignment = Enum.TextXAlignment.Left
    cur.TextColor3 = DIMTEXT
    cur.Font = Enum.Font.Gotham
    cur.TextSize = 12
    floorSec(cur, 20)

    local spawnBtn = Instance.new("TextButton")
    spawnBtn.BackgroundColor3 = ITEM
    spawnBtn.BorderSizePixel = 0
    spawnBtn.Text = "  Go to Spawn"
    spawnBtn.TextXAlignment = Enum.TextXAlignment.Left
    spawnBtn.TextColor3 = TEXT
    spawnBtn.Font = Enum.Font.Gotham
    spawnBtn.TextSize = 12
    floorSec(spawnBtn, 28)
    Instance.new("UICorner", spawnBtn).CornerRadius = UDim.new(0, 4)
    spawnBtn.MouseButton1Click:Connect(function()
        local ev = ReplicatedStorage:FindFirstChild("Event")
        if ev then ev:FireServer("Checkpoints", {"TeleportToSpawn"}) end
    end)
end
local floorButtons = {}
floorUI = function()
    for _, b in ipairs(floorButtons) do b:Destroy() end
    floorButtons = {}
    -- ordered official floors first, then any extra discovered places
    local list = {}
    for _, f in ipairs(FLOOR_ORDER) do table.insert(list, f) end
    local inOrder = {}
    for _, f in ipairs(FLOOR_ORDER) do inOrder[f.id] = true end
    local extras = {}
    for id in pairs(knownFloors) do
        if not inOrder[id] then table.insert(extras, {id = id, label = "Place " .. id}) end
    end
    table.sort(extras, function(a, b) return a.id < b.id end)
    for _, f in ipairs(extras) do table.insert(list, f) end
    for _, fl in ipairs(list) do
        local id = fl.id
        local btn = Instance.new("TextButton")
        btn.BackgroundColor3 = id == game.PlaceId and ACCENT or ITEM
        btn.BorderSizePixel = 0
        btn.Text = "  " .. (floorNames[id] or fl.label) .. (id == game.PlaceId and "  (you are here)" or "")
        btn.TextXAlignment = Enum.TextXAlignment.Left
        btn.TextColor3 = TEXT
        btn.Font = Enum.Font.Gotham
        btn.TextSize = 12
        floorSec(btn, 26)
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)
        btn.MouseButton1Click:Connect(function()
            local fn = ReplicatedStorage:FindFirstChild("Function")
            if fn then
                print("[SB2] teleporting to floor " .. id)
                task.spawn(function() pcall(function() fn:InvokeServer("Teleport", id) end) end)
            end
        end)
        table.insert(floorButtons, btn)
    end
    -- manual entry for IDs not yet discovered (rebuilt each redraw, so track it)
    local row = Instance.new("Frame")
    row.BackgroundColor3 = ITEM
    row.BorderSizePixel = 0
    floorSec(row, 54)
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 4)
    table.insert(floorButtons, row)
    local lbl = Instance.new("TextLabel")
    lbl.BackgroundTransparency = 1
    lbl.Position = UDim2.fromOffset(10, 0)
    lbl.Size = UDim2.new(1, -20, 0, 22)
    lbl.Text = "Go to place ID (press Enter):"
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.TextColor3 = DIMTEXT
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 12
    lbl.Parent = row
    local box = Instance.new("TextBox")
    box.Position = UDim2.fromOffset(10, 24)
    box.Size = UDim2.new(1, -20, 0, 22)
    box.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    box.PlaceholderText = "e.g. 2659143505"
    box.Text = ""
    box.TextColor3 = TEXT
    box.Font = Enum.Font.Gotham
    box.TextSize = 12
    box.ClearTextOnFocus = false
    box.Parent = row
    Instance.new("UICorner", box).CornerRadius = UDim.new(0, 4)
    box.FocusLost:Connect(function(enter)
        if enter then
            local id = tonumber(box.Text)
            if id then
                local fn = ReplicatedStorage:FindFirstChild("Function")
                if fn then
                    print("[SB2] teleporting to floor " .. id)
                    task.spawn(function() pcall(function() fn:InvokeServer("Teleport", id) end) end)
                end
            end
            box.Text = ""
        end
    end)
end
floorUI()

local moveSec = newSection(main, "Movement")
addSlider(moveSec, "Walk Speed", 16, 24, 16, function(v) T.WalkSpeed = v
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.WalkSpeed = v end
end)
addSlider(moveSec, "Jump Power", 50, 200, 50, function(v) T.JumpPower = v
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.UseJumpPower = true; hum.JumpPower = v end
end)

-- Drop Log tab
local dropTab = newTab("Drop Log")
local dropSec = newSection(dropTab, "Drops this session")
local dropEntries = {}
dropLogUI = function()
    for _, c in ipairs(dropEntries) do c:Destroy() end
    dropEntries = {}
    local count = Instance.new("TextLabel")
    count.BackgroundTransparency = 1
    count.Text = "  total: " .. #dropLog .. " drops"
    count.TextXAlignment = Enum.TextXAlignment.Left
    count.TextColor3 = ACCENT
    count.Font = Enum.Font.GothamBold
    count.TextSize = 12
    dropSec(count, 20)
    table.insert(dropEntries, count)
    for i, e in ipairs(dropLog) do
        if i > 60 then break end
        local l = Instance.new("TextLabel")
        l.BackgroundTransparency = 1
        l.Text = string.format("  %s  [%s]  %s", e.time, e.rarity, e.name)
        l.TextXAlignment = Enum.TextXAlignment.Left
        l.TextColor3 = DIMTEXT
        l.Font = Enum.Font.Gotham
        l.TextSize = 12
        dropSec(l, 18)
        table.insert(dropEntries, l)
    end
end
do
    local clear = Instance.new("TextButton")
    clear.BackgroundColor3 = ITEM
    clear.BorderSizePixel = 0
    clear.Text = "  Clear log"
    clear.TextXAlignment = Enum.TextXAlignment.Left
    clear.TextColor3 = TEXT
    clear.Font = Enum.Font.Gotham
    clear.TextSize = 12
    dropSec(clear, 26)
    Instance.new("UICorner", clear).CornerRadius = UDim.new(0, 4)
    clear.MouseButton1Click:Connect(function()
        dropLog = {}
        dropLogUI()
    end)
end
dropLogUI()

-- drop scanner: notifications often UPDATE an existing label's .Text instead of
-- creating a new one, so DescendantAdded never fires. Poll all visible labels
-- for rarity keywords instead - catches both new and updated text.
task.spawn(function()
    local seen = {} -- text -> last-seen clock time
    while Screen.Parent do
        pcall(function()
            local pg = LocalPlayer:FindFirstChildOfClass("PlayerGui")
            if pg then
                local now = os.clock()
                for _, d in ipairs(pg:GetDescendants()) do
                    if d:IsA("TextLabel") and type(d.Text) == "string" and #d.Text > 3 then
                        local low = d.Text:lower()
                        for r in pairs(RARITIES) do
                            if low:find(r, 1, true) then
                                local lastSeen = seen[d.Text] or 0
                                if now - lastSeen > 20 then
                                    seen[d.Text] = now
                                    recordDrop(d.Text, RARITIES[r])
                                    if T.RemoteLog then print("[GuiScan] " .. d.Text) end
                                else
                                    seen[d.Text] = now
                                end
                                break
                            end
                        end
                    end
                end
            end
        end)
        task.wait(0.5)
    end
end)

local settings = newTab("Settings")
local setSec = newSection(settings, "Hotkeys")
addKeybind(setSec, "Pause All (master toggle)", T.ToggleKey, function(key) end)

local themeSec = newSection(settings, "Theme")
addToggle(themeSec, "RGB Animations", true, function(v) T.RGBOn = v end)
addSlider(themeSec, "RGB Speed", 0.2, 5, 1.5, function(v) T.RGBSpeed = v end)

local dbgSec = newSection(settings, "Debug")
addToggle(dbgSec, "Remote Logger (prints to console)", false, function(v) T.RemoteLog = v end)

----------------------------------------------------------------
-- RGB LOOP
----------------------------------------------------------------
RunService.Heartbeat:Connect(function()
    if T.RGBOn then
        local hue = (tick() * T.RGBSpeed * 0.2) % 1
        local c = Color3.fromHSV(hue, 0.75, 1)
        local hex = string.format("#%02X%02X%02X",
            math.floor(c.R * 255 + 0.5), math.floor(c.G * 255 + 0.5), math.floor(c.B * 255 + 0.5))
        Title.Text = "<font color='" .. hex .. "'>MajesticModz'z SB2 Hub</font>"
        for _, entry in ipairs(rgbKnobs) do
            if entry.getState() then
                entry.knob.BackgroundColor3 = c
            end
        end
    else
        Title.Text = "MajesticModz'z SB2 Hub"
        for _, entry in ipairs(rgbKnobs) do
            if entry.getState() then
                entry.knob.BackgroundColor3 = ACCENT
            end
        end
    end
end)

----------------------------------------------------------------
-- MAIN LOOPS
----------------------------------------------------------------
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
            and "  MajesticModz'z SB2 Hub <font color='#7e48e0'>| ON</font>"
            or  "  MajesticModz'z SB2 Hub <font color='#7e48e0'>| PAUSED</font>"
    end
end)

-- hover
RunService.Heartbeat:Connect(function()
    if not (masterOn and T.HoverFarm) then return end
    local ok, err = pcall(function()
        local char, hrp = getChar()
        if not hrp then return end
        local target = pickTarget(hrp)
        if target then
            hrp.CFrame = CFrame.new(
                target.hrp.Position + Vector3.new(0, T.HoverHeight, 0),
                target.hrp.Position)
            hrp.AssemblyLinearVelocity = Vector3.zero
        end
    end)
    if not ok then Status.Text = "hover err: " .. tostring(err):sub(1, 60) end
end)

-- auto-refresh mob + boss lists periodically (mobs stream in after load)
task.spawn(function()
    while Screen.Parent do
        task.wait(15)
        if Screen.Parent then
            pcall(refreshMobList)
            pcall(refreshBossList)
            pcall(refreshPortalList)
        end
    end
end)

-- attacks: hits ALL mobs in range, not just the nearest one
task.spawn(function()
    while Screen.Parent do
        local ok, err = pcall(function()
            if masterOn then
                local char, hrp = getChar()
                if hrp then
                    local hum = char:FindFirstChildOfClass("Humanoid")
                    if hum then
                        hum.WalkSpeed = T.WalkSpeed
                        hum.UseJumpPower = true
                        hum.JumpPower = T.JumpPower
                    end
                    if T.KillAura then
                        if not lastCombatPayload then trySelfArm() end
                        local mobs = findMobs(hrp.Position, false) -- aura ignores mob selection
                        local hitCount = 0
                        for _, m in ipairs(mobs) do
                            if m.dist <= T.AttackRange then
                                if swingRemote(m) then
                                    hitCount = hitCount + 1
                                    for i = 2, T.HitsPerSwing do
                                        swingRemote(m)
                                    end
                                else
                                    swing(m)
                                    hitCount = hitCount + 1
                                end
                            end
                        end
                        if hitCount > 0 then
                            -- trim hits older than 5s for the hits/sec meter
                            local now = os.clock()
                            while #recentHits > 0 and now - recentHits[1] > 5 do table.remove(recentHits, 1) end
                            Status.Text = string.format("attacking %d mob(s) x%d | %.1f hits/sec registered",
                                hitCount, T.HitsPerSwing, #recentHits / 5)
                        else
                            local t = mobs[1]
                            Status.Text = t and string.format("nearest %s at %.0fst (out of range)",
                                t.model.Name, t.dist) or "no mobs on this floor"
                        end
                    else
                        local t = pickTarget(hrp)
                        Status.Text = t and string.format("tracking %s (%d hp) - aura off",
                            t.model.Name, mobHealth(t.model)) or "no mobs in range"
                    end
                end
            else
                Status.Text = "paused (F)"
            end
        end)
        if not ok then
            Status.Text = "err: " .. tostring(err):sub(1, 60)
            print("[SB2] loop error: " .. tostring(err))
        end
        task.wait(T.AttackRate + math.random() * 0.02)
    end
end)

print("[MajesticModz SB2 Hub] v20 loaded OK - combo cycle, broad boss scan, drop parse v2.")
