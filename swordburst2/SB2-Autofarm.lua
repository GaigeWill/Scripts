-- MajesticModz'z SB2 Hub - v49 (Linoria UI)
-- Repo: https://github.com/GaigeWill/Scripts
-- UI: LinoriaLib by violin-suzutsuki/mstudio45 (https://github.com/mstudio45/LinoriaLib)

print("[MajesticModz SB2 Hub] v49 (Linoria UI) starting...")

local Players = game:GetService("Players")
local UserInput = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VirtualUser = game:GetService("VirtualUser")
local LocalPlayer = Players.LocalPlayer

----------------------------------------------------------------
-- LOAD LINORIA
----------------------------------------------------------------
local LinoriaRepo = "https://raw.githubusercontent.com/mstudio45/LinoriaLib/main/"
local okLib, Library = pcall(function() return loadstring(game:HttpGet(LinoriaRepo .. "Library.lua"))() end)
if not okLib or not Library then
    warn("[MajesticModz SB2 Hub] failed to load LinoriaLib: " .. tostring(Library))
    return
end
local okTM, ThemeManager = pcall(function() return loadstring(game:HttpGet(LinoriaRepo .. "addons/ThemeManager.lua"))() end)
local okSM, SaveManager = pcall(function() return loadstring(game:HttpGet(LinoriaRepo .. "addons/SaveManager.lua"))() end)
print("[MajesticModz SB2 Hub] Linoria loaded (ThemeManager: " .. tostring(okTM) .. ", SaveManager: " .. tostring(okSM) .. ")")

----------------------------------------------------------------
-- CONFIG / STATE
----------------------------------------------------------------
local T = {
    KillAura = false,
    AttackRange = 30,
    AttackRate = 0.03,
    HitsPerSwing = 10,
    ComboCycle = true,
    TargetOnly = "",
    HoverFarm = false,
    AutoTravel = true,   -- hover farm warps to the target's known position when none is loaded nearby
    BossCycle = false,   -- boss > living minis > regular mobs rotation
    HoverHeight = 17,
    WalkSpeed = 16,
    JumpPower = 50,
    ToggleKey = Enum.KeyCode.F,
    RemoteLog = false,
    QuietLog = true,    -- hide mob walk/combat spam in the remote log
    AntiAfk = true,
    Blackout = false,   -- Between blackout wave: stand in the light orb
    Blink = false,      -- Between: teleport-orbit to defeat homing projectiles
    RGBOn = true,
    RGBSpeed = 1.5,
}

local masterOn = true
local installRemoteHook
local lastCombatPayload
local dropLog = {}      -- {time, name, rarity} newest first
local dropLogUI = nil   -- redraw fn, set when Drop Log tab builds
local recentHits = {}   -- hits/sec meter
local statusText = "idle"
local TELE = { fired = false } -- set when the game itself calls TeleportService
local bossCycleCat = {} -- name -> "Regular"/"Mini"/"Boss" (wiki map, set by refreshMobData)
local bossCycleTarget = nil -- current boss-cycle focus {model, hrp, cat, prio}

----------------------------------------------------------------
-- FLOOR DATA (persisted)
----------------------------------------------------------------
local knownFloors = {}
local floorNames = {} -- id -> display name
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

-- static mob/boss lists per placeId (from the SB2 wiki, Dec 2026): keeps the
-- dropdowns fully populated at spawn even where the client hasn't streamed yet.
-- positions are still only known from exploration (the cache adds those).
local WIKI_MOBS = {
    [542351431] = { -- Virhst Woodlands
        regulars = {"Frenzy Boar","Hermit Crab","Wolf","Earthen Boar","Earthen Crab","Bear","Draconite","Ruin Knight","Ruined Kobold Knight","Ruin Kobold Knight","Wood Chest","Iron Chest"},
        minis = {"Dire Wolf","Ruined Kobold Lord"},
        bosses = {"Rahjin the Thief King"},
    },
    [548231754] = { -- Redveil Grove
        regulars = {"Leaf Beetle","Leaf Ogre","Leafray","Pearl Keeper","Wasp","Giant Ruins Hornet","Bushback Tortoise","Wood Chest","Iron Chest"},
        minis = {"Redthorn Tortoise","Pearl Guardian"},
        bosses = {"Borik the BeeKeeper"},
    },
    [572487908] = { -- Hidden Wilds
        regulars = {"Wattlechin Crocodile","Bamboo Spiderling","Treehorse","Treeray","Birchman","Boneling","Bamboo Spider","Dungeon Dweller","Lion Protector","Wood Chest","Iron Chest","Ancient Chest","Gold Chest"},
        minis = {"Rotling"},
        bosses = {"Irath the Lion"},
    },
    [582198062] = { -- Entoloma Gloomlands
        regulars = {"Jelly Wisp","Firefly","Shroom Back Clam","Gloom Shroom","Horned Sailfin Iguana","Blightmouth","Snapper","Iron Chest","Gold Chest"},
        minis = {"Frogazoid"},
        bosses = {"Smashroom the Mushroom Behemoth"},
    },
    [548878321] = { -- Blooming Plateau
        regulars = {"Giant Praying Mantis","Petal Knight","Leaf Rhino","Sky Raven","Forest Wanderer","Wingless Hippogriff","Dungeon Crusader","Iron Chest","Gold Chest"},
        minis = {"Hippogriff"},
        bosses = {"Formaug the Jungle Giant"},
    },
    [580239979] = { -- Desolate Dunes
        regulars = {"Girdled Lizard","Angry Cactus","Desert Vulture","Giant Centipede","Sand Scorpion","Green Patrolman","Patrolman Elite","Centaurian Defender","Iron Chest","Gold Chest"},
        minis = {"Fire Scorpion"},
        bosses = {"Sa'jun the Centurian Chieftain"},
    },
    [555980327] = { -- Avalanche Expanse
        regulars = {"Snowgre","Angry Snowman","Icewhal","Snowhorse","Ice Walker","Ice Elemental","Iron Chest"},
        minis = {"Alpha Icewhal","Qerach The Forgotten Golem"},
        bosses = {"Ra'thae the Ice King"},
    },
    [573267292] = { -- Va' Rok
        regulars = {"Batting Eye","Lingerer","Fishrock Spider","Undead Warrior","Reptasaurus","Ent","Enraged Lingerer","Undead Berserker","Iron Chest","Gold Chest"},
        minis = {"Gargoyle Reaper","Polyserpant"},
        bosses = {"Mortis the Flaming Sear"},
    },
    [2659143505] = { -- Transylvania
        regulars = {"Minion","Shady Villager","Winged Minion","Grunt","Guard Hound","Clay Giant","Wendigo","Undead Servant","Iron Chest","Gold Chest"},
        minis = {"Baal, The Tormentor"},
        bosses = {"Grim, The Overseer"},
    },
    [5287433115] = { -- Hypersiddia
        regulars = {"Reaper","Elite Reaper","Sentry","Watcher","Soul Eater","Command Falcon","Armageddon Eagle","Shadow Figure","Meta Figure","???????","Rogue Android","DJ Reaper","Wa, the Curious","Diamond Chest","Neon Chest"},
        minis = {"Duality Reaper","Za, the Eldest","Ra, the Enlightener","Ka, the Mischief","Da, the Demeanor"},
        bosses = {"Saurus, the All-Seeing"},
    },
    [6144637080] = { -- Sector-235
        regulars = {"Crystal Lizard","Radio Slug","Newborn Abomination","Bat","Scav","Elite Scav","Failed Experiment","Blue Failed Experiment","Orange Failed Experiment","Ancient Chest","Ancient Wood Chest"},
        minis = {"Radioactive Experiment","Warlord","Limor the Devourer","C-618 Uriotol, The Forgotten Hunter"},
        bosses = {"Suspended Unborn"},
    },
}

-- static teleport positions for bosses/minis (community coords from the public
-- Bluu SB2 script, cross-checked against floor place IDs). Cache positions
-- from your own exploration always win over these.
local WIKI_POS = {
    [542351431] = { -- Virhst Woodlands
        ["Rahjin the Thief King"] = Vector3.new(-2942.51099, -125.638321, 336.995087),
        ["Dire Wolf"] = Vector3.new(139.343933, 225.040985, -132.926147),
    },
    [548231754] = { -- Redveil Grove
        ["Borik the BeeKeeper"] = Vector3.new(-2452.30371, 411.394135, -8925.62598),
        ["Redthorn Tortoise"] = Vector3.new(-2181.09204, 466.482727, -8955.31055),
    },
    [555980327] = { -- Avalanche Expanse
        ["Ra'thae the Ice King"] = Vector3.new(448.331146, 4279.3374, -385.050385),
        ["Alpha Icewhal"] = Vector3.new(-381.196564, 4184.99902, -327.238312),
    },
    [572487908] = { -- Hidden Wilds
        ["Irath the Lion"] = Vector3.new(-2318.12964, 2280.41992, -514.067749),
        ["Rotling"] = Vector3.new(-1361.35596, 5173.21387, -390.738007),
    },
    [580239979] = { -- Desolate Dunes
        ["Sa'jun the Centurian Chieftain"] = Vector3.new(2189.17822, 1308.125, -121.071182),
        ["Fire Scorpion"] = Vector3.new(2188.29614, 1255.37036, -407.864594),
    },
    [582198062] = { -- Entoloma Gloomlands
        ["Smashroom the Mushroom Behemoth"] = Vector3.new(3347.78955, 800.043884, -804.310425),
        ["Frogazoid"] = Vector3.new(3336.35645, 747.824036, -614.307983),
    },
    [548878321] = { -- Blooming Plateau
        ["Formaug the Jungle Giant"] = Vector3.new(1848.35413, 4110.43945, 7723.38623),
        ["Hippogriff"] = Vector3.new(-811.7854, 3179.59814, -949.255676),
    },
    [573267292] = { -- Va' Rok
        ["Mortis the Flaming Sear"] = Vector3.new(12241.4648, 461.776215, -3655.09009),
        ["Gargoyle Reaper"] = Vector3.new(-255.197311, 3077.04272, -4604.19238),
        ["Polyserpant"] = Vector3.new(1973.94238, 2986.00952, -4486.8125),
    },
    [2659143505] = { -- Transylvania
        ["Grim, The Overseer"] = Vector3.new(45.494194, 1003.77246, 25432.9902),
        ["Baal, The Tormentor"] = Vector3.new(-894.185791, 467.646698, 6505.85254),
    },
    [5287433115] = { -- Hypersiddia
        ["Saurus, the All-Seeing"] = Vector3.new(4916.49414, 2312.97021, 7762.28955),
        ["Duality Reaper"] = Vector3.new(4763.06934, 501.713593, -4344.83838),
        ["Za, the Eldest"] = Vector3.new(4001.55908, 421.515015, -3794.19727),
        ["Ra, the Enlightener"] = Vector3.new(4801.12695, 1646.30347, 2083.19116),
        ["Wa, the Curious"] = Vector3.new(4821.5874, 3226.32788, 5868.81787),
    },
    [6144637080] = { -- Sector-235
        ["Suspended Unborn"] = Vector3.new(-5324.62305, 427.934784, 3754.23682),
        ["Limor the Devourer"] = Vector3.new(-1093.02625, -169.141785, 7769.1875),
        ["Radioactive Experiment"] = Vector3.new(-4643.86816, 425.090515, 3782.8252),
    },
}

local function loadFloors()
    pcall(function()
        if isfile("SB2Floors.txt") then
            for line in readfile("SB2Floors.txt"):gmatch("[^\r\n]+") do
                local id, name = line:match("^(%d+)|?(.*)$")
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
local floorUI = nil -- redraw floors dropdown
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
recordFloor(game.PlaceId)
for id in pairs(knownFloors) do fetchFloorName(id) end

----------------------------------------------------------------
-- MOB CACHE (persisted per floor - lets the menus show every
-- mob/boss from spawn even before the client streams them in)
----------------------------------------------------------------
-- file format: placeId|name|difficulty|class|hp|x|y|z
local mobCache = {} -- [placeId] = { [name] = {diff, class, hp, pos} }
local function loadMobCache()
    pcall(function()
        if isfile("SB2Mobs.txt") then
            for line in readfile("SB2Mobs.txt"):gmatch("[^\r\n]+") do
                local pid, name, diff, class, hp, x, y, z =
                    line:match("^(%d+)|([^|]*)|([^|]*)|([^|]*)|(%d+)|([%-%d%.]+)|([%-%d%.]+)|([%-%d%.]+)$")
                local n = tonumber(pid)
                if n and name ~= "" then
                    mobCache[n] = mobCache[n] or {}
                    mobCache[n][name] = {
                        diff = diff ~= "" and diff or nil,
                        class = class,
                        hp = tonumber(hp) or 0,
                        pos = Vector3.new(tonumber(x) or 0, tonumber(y) or 0, tonumber(z) or 0),
                    }
                end
            end
        end
    end)
end
local function saveMobCache()
    pcall(function()
        local lines = {}
        for pid, recs in pairs(mobCache) do
            for name, r in pairs(recs) do
                lines[#lines+1] = string.format("%d|%s|%s|%s|%d|%.1f|%.1f|%.1f",
                    pid, name, r.diff or "", r.class or "", r.hp or 0,
                    r.pos and r.pos.X or 0, r.pos and r.pos.Y or 0, r.pos and r.pos.Z or 0)
            end
        end
        writefile("SB2Mobs.txt", table.concat(lines, "\n"))
    end)
end
loadMobCache()

-- portal cache: placeId|label|x|y|z (portals only exist client-side when
-- streamed in, so cache their pad positions for spawn-time access)
local portalCache = {} -- [placeId] = { [label] = {pos = Vector3} }
local function loadPortalCache()
    pcall(function()
        if isfile("SB2Portals.txt") then
            for line in readfile("SB2Portals.txt"):gmatch("[^\r\n]+") do
                local pid, label, x, y, z = line:match("^(%d+)|([^|]*)|([%-%d%.]+)|([%-%d%.]+)|([%-%d%.]+)$")
                local n = tonumber(pid)
                if n and label ~= "" then
                    portalCache[n] = portalCache[n] or {}
                    portalCache[n][label] = { pos = Vector3.new(tonumber(x) or 0, tonumber(y) or 0, tonumber(z) or 0) }
                end
            end
        end
    end)
end
local function savePortalCache()
    pcall(function()
        local lines = {}
        for pid, recs in pairs(portalCache) do
            for label, r in pairs(recs) do
                lines[#lines+1] = string.format("%d|%s|%.1f|%.1f|%.1f", pid, label,
                    r.pos.X, r.pos.Y, r.pos.Z)
            end
        end
        writefile("SB2Portals.txt", table.concat(lines, "\n"))
    end)
end
loadPortalCache()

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

-- BOSS CYCLE: priority picker - the selected boss (if alive) beats any boss,
-- bosses beat living minis, minis beat regulars, regulars fill the gaps.
-- Chests always count as regulars so they don't hijack the mini tier.
local function pickCycleMob(hrp)
    local best = nil
    local selected = T.TargetOnly
    for _, m in ipairs(listMobs()) do
        if isMob(m) then
            local mhrp = m:FindFirstChild("HumanoidRootPart")
            if mhrp then
                local cat = bossCycleCat[m.Name]
                if not cat then
                    local entity = m:FindFirstChild("Entity")
                    local diff = entity and entity:FindFirstChild("Difficulty")
                    cat = (diff and diff.Value ~= "") and "Regular" or "Mini"
                end
                if m.Name:lower():find("chest", 1, true) then cat = "Regular" end
                local prio = (cat == "Boss" and 3) or (cat == "Mini" and 2) or 1
                if selected ~= "" and m.Name == selected and cat == "Boss" then prio = 4 end
                local dist = (mhrp.Position - hrp.Position).Magnitude
                if not best or prio > best.prio or (prio == best.prio and dist < best.dist) then
                    best = { model = m, hrp = mhrp, cat = cat, prio = prio, dist = dist }
                end
            end
        end
    end
    return best
end

-- ask the server to stream instances around a position (helps when
-- teleporting to cached mob/portal spots from spawn)
local function streamAround(pos)
    if typeof(pos) ~= "Vector3" then return end
    task.spawn(function()
        pcall(function() LocalPlayer:RequestStreamAroundAsync(pos) end)
    end)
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
-- REMOTE HOOK (combat capture + drop log + floor detection)
----------------------------------------------------------------
local RARITIES = {
    common = "Common", uncommon = "Uncommon", rare = "Rare", epic = "Epic",
    legendary = "Legendary", mythic = "Mythic", unique = "Unique", exotic = "Exotic",
    tribute = "Tribute", uncommonly = nil,
}
local RARITY_COLORS = {
    common = Color3.fromRGB(185, 185, 185),
    uncommon = Color3.fromRGB(96, 200, 96),
    rare = Color3.fromRGB(70, 155, 255),
    epic = Color3.fromRGB(185, 100, 255),
    legendary = Color3.fromRGB(255, 175, 40),
    mythic = Color3.fromRGB(255, 90, 90),
    unique = Color3.fromRGB(70, 220, 230),
    exotic = Color3.fromRGB(255, 120, 205),
    tribute = Color3.fromRGB(230, 220, 130),
    ["?"] = Color3.fromRGB(150, 150, 150),
}
local NON_NAMES = { ["loot"] = true, ["drop"] = true, ["drops"] = true, ["item"] = true, ["items"] = true, ["reward"] = true }
-- longest keyword first so "uncommon" is checked before its substring "common"
local RARITY_ORDER = {}
for r in pairs(RARITIES) do table.insert(RARITY_ORDER, r) end
table.sort(RARITY_ORDER, function(a, b) return #a > #b end)

local lastDropSig, lastDropTime = "", 0
local function recordDrop(name, rarity)
    if not name or name == "" then return end
    local sig = tostring(name) .. "|" .. tostring(rarity)
    local now = os.clock()
    if sig == lastDropSig and now - lastDropTime < 3 then return end
    lastDropSig, lastDropTime = sig, now
    table.insert(dropLog, 1, { time = os.date("%H:%M:%S"), name = name, rarity = rarity or "?" })
    if #dropLog > 100 then table.remove(dropLog) end
    if dropLogUI then dropLogUI() end
    print("[DropLog] " .. tostring(rarity) .. " - " .. tostring(name))
end

local function parseDropArgs(v, depth)
    depth = depth or 0
    if depth > 5 then return end
    local ty = typeof(v)
    if ty == "table" then
        local name = v.Name or v.name or v.Item or v.item
        local rarity = v.Rarity or v.rarity
        if typeof(name) == "string" and typeof(rarity) == "string" then
            recordDrop(name, rarity)
            return
        end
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

    local TeleportService = game:GetService("TeleportService")
    pcall(function()
        local old
        old = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
            local m = getnamecallmethod()
            if self == TeleportService and (m == "Teleport" or m == "TeleportToPlaceInstance") then
                TELE.fired = true
                print("[SB2] FLOOR TELEPORT to place: " .. tostring((...)))
                return old(self, ...)
            end
            if m == "FireServer" or m == "InvokeServer" then
                local args = table.pack(...)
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

    -- incoming (server -> client)
    task.delay(2, function()
    pcall(function()
        local ev = ReplicatedStorage:FindFirstChild("Event")
        if ev then
            ev.OnClientEvent:Connect(function(...)
                local args = table.pack(...)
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
                    -- quiet mode: drop mob walk/damage spam so real events stand out
                    local noisy = false
                    if T.QuietLog then
                        if typeof(args[1]) == "string" and args[1] == "Mobs" then noisy = true end
                        if typeof(args[1]) == "string" and args[1] == "Graphics" and typeof(args[2]) == "table"
                            and (args[2][1] == "Damage Text" or args[2][1] == "Combat Hit") then noisy = true end
                    end
                    if not noisy then
                        local parts = {}
                        for i = 1, args.n do
                            parts[i] = ser(args[i])
                        end
                        print("[RemoteLog IN] " .. table.concat(parts, " | "))
                    end
                end
            end)
        end
    end)
    end)
end
pcall(installRemoteHook)
print("[v49] remote hook ok")

----------------------------------------------------------------
-- AUTO DISMANTLER (remote format from public SB2 scripts:
-- Event:FireServer("Equipment", {"Dismantle", {item, ...}}))
----------------------------------------------------------------
local dismantleEnabled = false
local dismantleRar = { ["Common"] = true }

local function getInventory()
    local prof = ReplicatedStorage:FindFirstChild("Profiles")
    prof = prof and prof:FindFirstChild(LocalPlayer.Name)
    return prof and prof:FindFirstChild("Inventory")
end

local function itemRarity(item)
    local r = item:FindFirstChild("Rarity")
    if r and r.Value and r.Value ~= "" then return r.Value end
    local db = ReplicatedStorage:FindFirstChild("Database")
    local items = db and db:FindFirstChild("Items")
    local t = items and items:FindFirstChild(item.Name)
    if t then
        local r2 = t:FindFirstChild("Rarity")
        if r2 and r2.Value and r2.Value ~= "" then return r2.Value end
    end
    return nil
end

local function isEquippedItem(item)
    if item:FindFirstChild("Equipped") then return true end
    local char = LocalPlayer.Character
    if char then
        for _, t in ipairs(char:GetChildren()) do
            if t:IsA("Tool") and t.Name == item.Name then return true end
        end
    end
    local prof = ReplicatedStorage:FindFirstChild("Profiles")
    prof = prof and prof:FindFirstChild(LocalPlayer.Name)
    local eq = prof and prof:FindFirstChild("Equipped")
    if eq and eq:FindFirstChild(item.Name) then return true end
    return false
end

local function fireDismantle(items)
    local ev = ReplicatedStorage:FindFirstChild("Event")
    if ev then ev:FireServer("Equipment", {"Dismantle", items}) end
end

local dismantleConn = nil
local function ensureDismantleWatcher()
    if dismantleConn then return end
    task.spawn(function()
        local t0 = os.clock()
        local inv
        while os.clock() - t0 < 20 do
            inv = getInventory()
            if inv then break end
            task.wait(0.5)
        end
        if not inv or Library.Unloaded then return end
        dismantleConn = inv.ChildAdded:Connect(function(item)
            task.delay(1, function()
                if not dismantleEnabled or Library.Unloaded then return end
                if not item.Parent then return end
                if item:FindFirstChild("Count") then return end -- stackables (crystals etc)
                if isEquippedItem(item) then return end
                local r = itemRarity(item)
                if r and dismantleRar[r] then
                    fireDismantle({item})
                    print("[Dismantler] " .. item.Name .. " (" .. r .. ")")
                end
            end)
        end)
    end)
end

local function dismantleAllNow()
    local inv = getInventory()
    if not inv then
        Library:Notify("Inventory not found yet - wait a few seconds")
        return
    end
    local batch = {}
    for _, item in ipairs(inv:GetChildren()) do
        if not item:FindFirstChild("Count") and not isEquippedItem(item) then
            local r = itemRarity(item)
            if r and dismantleRar[r] then table.insert(batch, item) end
        end
    end
    if #batch > 0 then
        fireDismantle(batch)
        Library:Notify("Dismantling " .. #batch .. " item(s)")
        print("[Dismantler] bulk dismantle: " .. #batch .. " items")
    else
        Library:Notify("Nothing to dismantle (check rarity toggles)")
    end
end

----------------------------------------------------------------
-- WINDOW
----------------------------------------------------------------
-- capture default colors before any RGB loop touches them
local DEFAULT_ACCENT = Library.AccentColor
local DEFAULT_ACCENT_DARK = Library.AccentColorDark
local DEFAULT_FONTCOLOR = Library.FontColor

-- (no DPI scale - it was compensating for the missing right column, which is
-- fixed now; native 100% keeps dropdown row hitboxes exactly where they look)

local Window = Library:CreateWindow({
    Title = "MajesticModz'z SB2 Hub",
    Center = true,
    AutoShow = true,
    Resizable = true,
    Size = UDim2.fromOffset(600, 500),
})

local Tabs = {
    Main = Window:AddTab("Main"),
    Teleport = Window:AddTab("Teleport"),
    Event = Window:AddTab("Event"),
    Between = Window:AddTab("The Between"),
    Upgrader = Window:AddTab("Upgrader"),
    Drops = Window:AddTab("Drop Log"),
    UISettings = Window:AddTab("UI Settings"),
}

Library:SetWatermarkVisibility(true)
Library:SetWatermark("MajesticModz'z SB2 Hub")
Library:OnUnload(function()
    print("[MajesticModz SB2 Hub] v21 unloaded")
end)

----------------------------------------------------------------
-- MAIN TAB
----------------------------------------------------------------
local auraGroup = Tabs.Main:AddLeftGroupbox("Kill Aura")
auraGroup:AddToggle("KillAura", {
    Text = "Kill Aura",
    Default = false,
    Callback = function(v) T.KillAura = v; currentTarget = nil end,
})
auraGroup:AddToggle("HoverFarm", {
    Text = "Hover Farm (float above mobs)",
    Default = false,
    Callback = function(v) T.HoverFarm = v end,
})
auraGroup:AddToggle("AutoTravel", {
    Text = "Auto Travel to target",
    Default = true,
    Callback = function(v) T.AutoTravel = v end,
})
auraGroup:AddSlider("HoverHeight", {
    Text = "Hover Height (neg = underfloor)",
    Default = 17, Min = -40, Max = 20, Rounding = 0, Suffix = " studs",
    Callback = function(v) T.HoverHeight = v end,
})
auraGroup:AddSlider("AttackRange", {
    Text = "Attack Range",
    Default = 30, Min = 5, Max = 30, Rounding = 0, Suffix = " studs",
    Callback = function(v) T.AttackRange = v end,
})
auraGroup:AddSlider("AttackRate", {
    Text = "Attack Rate",
    Default = 0.03, Min = 0.03, Max = 0.5, Rounding = 2, Suffix = "s",
    Callback = function(v) T.AttackRate = v end,
})
auraGroup:AddSlider("HitsPerSwing", {
    Text = "Hits Per Swing",
    Default = 10, Min = 1, Max = 10, Rounding = 0,
    Callback = function(v) T.HitsPerSwing = v end,
})
auraGroup:AddToggle("ComboCycle", {
    Text = "Combo Cycle (faster kills)",
    Default = true,
    Callback = function(v) T.ComboCycle = v; comboCounter = 0 end,
})

local bossGroup = Tabs.Main:AddLeftGroupbox("Boss Farm")
bossGroup:AddToggle("BossCycle", {
    Text = "Boss Cycle (boss > minis > mobs)",
    Default = false,
    Callback = function(v) T.BossCycle = v; bossCycleTarget = nil end,
})
bossGroup:AddLabel("Waits for the selected boss to spawn, kills it the moment it appears, then jumps to the next living miniboss, then farms regular mobs while everything is dead. Only teleports to LIVING mobs - no more warping to empty boss spawn spots. Run with Kill Aura on; hovering is built in.", true)

local moveGroup = Tabs.Main:AddLeftGroupbox("Movement")
moveGroup:AddSlider("WalkSpeed", {
    Text = "Walk Speed",
    Default = 16, Min = 16, Max = 100, Rounding = 0,
    Callback = function(v)
        T.WalkSpeed = v
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = v end
    end,
})
moveGroup:AddSlider("JumpPower", {
    Text = "Jump Power",
    Default = 50, Min = 50, Max = 200, Rounding = 0,
    Callback = function(v)
        T.JumpPower = v
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.UseJumpPower = true; hum.JumpPower = v end
    end,
})

local hotkeyGroup = Tabs.Main:AddLeftGroupbox("Hotkeys")
hotkeyGroup:AddInput("PauseKey", {
    Text = "Pause-all key (type it, Enter)",
    Default = "F",
    Finished = true,
    Placeholder = "F",
    Callback = function(txt)
        local key = tostring(txt):gsub("%s+", "")
        local kc = Enum.KeyCode[key] or (key ~= "" and Enum.KeyCode[key:upper()] or nil)
        if kc then
            T.ToggleKey = kc
            print("[SB2] pause key -> " .. kc.Name)
        end
    end,
})

-- MOB SELECTOR: three category dropdowns (regular / mini boss / boss)
local selGroup = Tabs.Main:AddRightGroupbox("Mob Selector")

local syncing = false
local selectorDDs = {}   -- Main tab dropdowns
local tpDDs = {}          -- Teleport tab dropdowns
local lastLists = { Regular = "", Mini = "", Boss = "" }
local targetLabel = nil   -- created after the dropdowns; live selection readout

local function closeMobDropdowns()
    for _, dd in ipairs(selectorDDs) do pcall(function() dd:CloseDropdown() end) end
    for _, dd in ipairs(tpDDs) do pcall(function() dd:CloseDropdown() end) end
end

local function setTarget(name) -- "" = all mobs
    T.TargetOnly = name
    currentTarget = nil
    syncing = true
    for _, dd in ipairs(selectorDDs) do
        local v = (name ~= "" and table.find(dd.Values, name)) and name or "All Mobs"
        pcall(function() dd:SetValue(v) end)
    end
    for _, dd in ipairs(tpDDs) do
        local v = (name ~= "" and table.find(dd.Values, name)) and name or "All Mobs"
        pcall(function() dd:SetValue(v) end)
    end
    syncing = false
    if targetLabel then
        pcall(function() targetLabel:SetText("Current target: " .. (name ~= "" and name or "All Mobs")) end)
    end
    statusText = "target: " .. (name ~= "" and name or "all mobs")
    print("[SB2] farm target -> " .. (name ~= "" and name or "all mobs"))
end

local function selectorCallback(v)
    if syncing then return end
    setTarget(v == "All Mobs" and "" or v)
    closeMobDropdowns()
end

for _, cat in ipairs({{"Regular", "Regular Mobs"}, {"Mini", "Mini Bosses"}, {"Boss", "Bosses"}}) do
    local dd = selGroup:AddDropdown("Sel" .. cat[1], {
        Text = cat[2],
        Values = {"All Mobs"},
        Default = "All Mobs",
        Searchable = true,
        MaxVisibleDropdownItems = 12,
        Callback = selectorCallback,
    })
    table.insert(selectorDDs, dd)
end
targetLabel = selGroup:AddLabel("Current target: All Mobs")
selGroup:AddLabel("Selection filters Hover Farm's target. Kill Aura always hits everything in range. Picking a mob here takes effect immediately - watch the readout above.", true)

-- AUTO DISMANTLER
local dismantleGroup = Tabs.Main:AddRightGroupbox("Auto Dismantler")
dismantleGroup:AddToggle("AutoDismantle", {
    Text = "Auto Dismantle (new drops)",
    Default = false,
    Callback = function(v)
        dismantleEnabled = v
        if v then ensureDismantleWatcher() end
    end,
})
dismantleGroup:AddButton({
    Text = "Dismantle All Now",
    Func = dismantleAllNow,
})
dismantleGroup:AddLabel("Toggles below pick which rarities get dismantled:", true)

-- rarity toggles built from the game's own item database
task.spawn(function()
    local rarities = {}
    local tries = 0
    while #rarities == 0 and tries < 4 and not Library.Unloaded do
        tries = tries + 1
        pcall(function()
            local db = ReplicatedStorage:FindFirstChild("Database")
            local items = db and db:FindFirstChild("Items")
            if items then
                for _, t in ipairs(items:GetChildren()) do
                    local r = t:FindFirstChild("Rarity")
                    if r and r.Value and r.Value ~= "" and not rarities[r.Value] then
                        rarities[r.Value] = true
                        table.insert(rarities, r.Value)
                    end
                end
            end
        end)
        if #rarities == 0 then task.wait(4) end
    end
    if #rarities == 0 then
        rarities = {"Common", "Uncommon", "Rare", "Epic", "Legendary"}
    end
    table.sort(rarities)
    for _, r in ipairs(rarities) do
        dismantleGroup:AddToggle("Dismantle" .. r, {
            Text = "Dismantle " .. r,
            Default = (r == "Common"),
            Callback = function(v) dismantleRar[r] = v end,
        })
    end
end)

----------------------------------------------------------------
-- TELEPORT TAB
----------------------------------------------------------------
local tpMobGroup = Tabs.Teleport:AddLeftGroupbox("Teleport to Mob")
local function teleportToMob(name)
    if name == "All Mobs" or name == "" then return end
    -- live mob first
    for _, m in ipairs(listMobs()) do
        if m.Name == name and m:FindFirstChild("HumanoidRootPart") then
            local char, hrp = getChar()
            if hrp then
                streamAround(m.HumanoidRootPart.Position)
                hrp.CFrame = CFrame.new(
                    m.HumanoidRootPart.Position + Vector3.new(0, T.HoverHeight, 0),
                    m.HumanoidRootPart.Position)
                statusText = "teleported to " .. name
                return true
            end
        end
    end
    -- fall back to the cached last-known position
    local recs = mobCache[game.PlaceId]
    local rec = recs and recs[name]
    if rec and rec.pos and rec.pos.Magnitude > 0 then
        local char, hrp = getChar()
        if hrp then
            streamAround(rec.pos)
            hrp.CFrame = CFrame.new(rec.pos + Vector3.new(0, T.HoverHeight, 0))
            Library:Notify("Teleported to " .. name .. " (last known spot)")
            statusText = "teleported to " .. name .. " (cached)"
            return true
        end
    end
    -- static community/wiki coordinates
    local wp = WIKI_POS[game.PlaceId]
    local wpos = wp and wp[name]
    if wpos then
        Library:Notify("Teleporting to " .. name .. "...")
        task.spawn(function()
            streamAround(wpos)
            task.wait(0.8)
            local char, hrp = getChar()
            if hrp and not Library.Unloaded then
                hrp.CFrame = CFrame.new(wpos + Vector3.new(0, T.HoverHeight, 0))
                streamAround(wpos)
                statusText = "teleported to " .. name .. " (static coords)"
            end
        end)
        return true
    end
    Library:Notify("No position known for " .. name .. " yet")
end

local function tpCallback(v)
    if syncing or v == "All Mobs" then return end
    print("[SB2] teleport request: " .. tostring(v))
    setTarget(v)
    closeMobDropdowns()
    local ok, err = pcall(teleportToMob, v)
    if not ok then print("[SB2] teleport error: " .. tostring(err)) end
end

for _, cat in ipairs({{"Regular", "Regular Mobs"}, {"Mini", "Mini Bosses"}, {"Boss", "Bosses"}}) do
    local dd = tpMobGroup:AddDropdown("TP" .. cat[1], {
        Text = cat[2],
        Values = {"All Mobs"},
        Default = "All Mobs",
        Searchable = true,
        MaxVisibleDropdownItems = 12,
        Callback = tpCallback,
    })
    table.insert(tpDDs, dd)
end
tpMobGroup:AddLabel("Picking a mob teleports to it (live spot, or its last known spot on this floor) and makes it the farm target.", true)

-- PORTALS (cached + live; teleport lands BESIDE the pad so the game's
-- own portal doesn't chain-teleport you around)
local portalGroup = Tabs.Teleport:AddLeftGroupbox("Portals")
local portalDD = portalGroup:AddDropdown("Portals", {
    Text = "Portal",
    Values = {},
    Default = nil,
    Searchable = true,
    MaxVisibleDropdownItems = 10,
    Callback = function(label)
        pcall(function() portalDD:CloseDropdown() end)
        local recs = portalCache[game.PlaceId]
        local rec = recs and recs[label]
        if rec then
            local char, hrp = getChar()
            if hrp then
                streamAround(rec.pos)
                -- offset sideways from the pad so we don't land ON it
                local side = Vector3.new(rec.pos.Z, 0, -rec.pos.X)
                if side.Magnitude > 0.01 then side = side.Unit * 9 else side = Vector3.new(9, 0, 0) end
                hrp.CFrame = CFrame.new(rec.pos + side + Vector3.new(0, 4, 0))
                statusText = "teleported to portal (" .. label .. ")"
            end
        end
    end,
})
portalGroup:AddLabel("You land beside the pad, not on it, so the portal can't yank you around.", true)

local floorGroup = Tabs.Teleport:AddRightGroupbox("Floor Travel")
local floorDD = nil
local floorLabelToId = {}
local function travelToFloor(id)
    local fn = ReplicatedStorage:FindFirstChild("Function")
    if not fn then
        print("[SB2] floor travel: Function remote not found")
        return
    end
    print("[SB2] teleporting to floor " .. id)
    TELE.fired = false
    task.spawn(function()
        local ok, res = pcall(function() return fn:InvokeServer("Teleport", id) end)
        print("[SB2] Teleport invoke -> ok=" .. tostring(ok) .. " result=" .. tostring(res))
        -- if the game's own teleport never started within 4s, fall back to a
        -- direct TeleportService hop (the server sometimes ignores the remote
        -- when you're nowhere near a portal, e.g. standing in Helmfirth)
        task.delay(4, function()
            if not TELE.fired and not Library.Unloaded then
                print("[SB2] remote teleport didn't fire - falling back to TeleportService")
                Library:Notify("Teleport remote ignored - forcing teleport")
                pcall(function() game:GetService("TeleportService"):Teleport(id, LocalPlayer) end)
            end
        end)
    end)
end
floorDD = floorGroup:AddDropdown("Floors", {
    Text = "Floor",
    Values = {},
    Default = nil,
    MaxVisibleDropdownItems = 14,
    Callback = function(label)
        pcall(function() floorDD:CloseDropdown() end)
        local id = floorLabelToId[label]
        if id then travelToFloor(id) end
    end,
})
floorGroup:AddInput("PlaceIdInput", {
    Text = "Go to place ID",
    Default = "",
    Numeric = true,
    Finished = true,
    Placeholder = "e.g. 2659143505",
    Callback = function(txt)
        local id = tonumber(txt)
        if id then travelToFloor(id) end
    end,
})
floorGroup:AddButton({
    Text = "Go to Spawn",
    Func = function()
        local ev = ReplicatedStorage:FindFirstChild("Event")
        if ev then ev:FireServer("Checkpoints", {"TeleportToSpawn"}) end
    end,
})
local floorInfoLabel = floorGroup:AddLabel("")
floorUI = function()
    local labels = {}
    floorLabelToId = {}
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
        local label = floorNames[fl.id] or fl.label
        if fl.id == game.PlaceId then label = label .. " (you are here)" end
        table.insert(labels, label)
        floorLabelToId[label] = fl.id
    end
    pcall(function() floorDD:SetValues(labels) end)
    floorInfoLabel:SetText("Current place: " .. game.PlaceId .. " (" .. (floorNames[game.PlaceId] or "?") .. ")")
end
floorUI()

----------------------------------------------------------------
-- EVENT TAB (Halloween Trick-or-Treat, Arcadia)
-- captured remotes (2026-12-13):
--   RemoteEvent "TrickOrTreat": FireServer("Knock")  (separate remote, found by name)
--   Function:InvokeServer("NPC", {"TrickOrTreat"}) -> "ApplyCurse" (the curse can kill you)
--   Function:InvokeServer("Shop", {"BuyItem", <Shop Folder>, <item instance>}) -> true
--   UI: {1="Chat", 2="CurrencyObtained", 3="Candy", 4=<n>}
----------------------------------------------------------------
local totGroup = Tabs.Event:AddLeftGroupbox("Trick or Treat")

local trickRemote = nil
local function getTrickRemote()
    if trickRemote and trickRemote.Parent then return trickRemote end
    local found = nil
    pcall(function()
        for _, d in ipairs(ReplicatedStorage:GetDescendants()) do
            if d:IsA("RemoteEvent") and d.Name == "TrickOrTreat" then found = d break end
        end
        if not found then
            for _, d in ipairs(workspace:GetDescendants()) do
                if d:IsA("RemoteEvent") and d.Name == "TrickOrTreat" then found = d break end
            end
        end
    end)
    trickRemote = found
    return found
end

local doorCache, doorCacheTime = {}, 0
local function findDoors(force)
    if not force and #doorCache > 0 and os.clock() - doorCacheTime < 60 then return doorCache end
    local seenPos, doors = {}, {}
    pcall(function()
        for _, d in ipairs(workspace:GetDescendants()) do
            local pos, prompt, model = nil, nil, nil
            if d:IsA("BasePart") and d.Name:lower():find("door") then
                pos = d.Position
                model = d:FindFirstAncestorOfClass("Model")
            elseif d:IsA("ProximityPrompt") then
                local at = (d.ActionText or ""):lower()
                local ot = (d.ObjectText or ""):lower()
                if at:find("knock") or ot:find("knock") or at:find("trick") or ot:find("door") then
                    prompt = d
                    local p = d.Parent
                    model = p and p:FindFirstAncestorOfClass("Model")
                    if p and p:IsA("BasePart") then
                        pos = p.Position
                    elseif p then
                        local pp = p:FindFirstChildWhichIsA("BasePart")
                        if pp then pos = pp.Position end
                    end
                end
            end
            if pos then
                local key = math.floor(pos.X / 8) .. "," .. math.floor(pos.Z / 8)
                if not seenPos[key] then
                    seenPos[key] = true
                    table.insert(doors, { pos = pos, prompt = prompt, model = model })
                end
            end
        end
    end)
    doorCache, doorCacheTime = doors, os.clock()
    return doors
end

-- the game marks the CURRENT door before the arrow renders: its prompt is the
-- enabled one, or the door model carries a Highlight. Riding that state
-- machine means we never wait on the arrow animation.
local function findActiveDoor(doors)
    for _, rec in ipairs(doors) do
        if rec.prompt and rec.prompt.Enabled then return rec end
    end
    for _, rec in ipairs(doors) do
        if rec.model then
            for _, c in ipairs(rec.model:GetChildren()) do
                if c:IsA("Highlight") and c.Enabled then return rec end
            end
        end
    end
    return nil
end

-- the event ARROW: an in-world indicator pointing at the next door. Found
-- once by name, then tracked live (position updates without rescanning).
local arrowInst = nil
local function getArrow()
    if arrowInst and arrowInst.Parent then return arrowInst end
    arrowInst = nil
    pcall(function()
        for _, d in ipairs(workspace:GetDescendants()) do
            if d.Name:lower():find("arrow") then
                if d:IsA("BasePart") or d:IsA("BillboardGui") or d:IsA("Attachment") then
                    arrowInst = d
                    break
                end
            end
        end
    end)
    return arrowInst
end
local function arrowTargetPos()
    local a = getArrow()
    if not a then return nil end
    if a:IsA("BasePart") then
        return a.Position
    elseif a:IsA("Attachment") then
        return a.WorldPosition
    elseif a:IsA("BillboardGui") then
        local ad = a.Adornee
        if ad then
            if ad:IsA("BasePart") then return ad.Position end
            if ad:IsA("Model") then return ad:GetPivot().Position end
        end
    end
    return nil
end

local autoKnock = false
local doorCountLabel = nil
local candyLabel = nil
local candyTotal = 0

totGroup:AddToggle("AutoKnock", {
    Text = "Auto Knock (farm candy)",
    Default = false,
    Callback = function(v)
        autoKnock = v
        if v then
            task.spawn(function()
                local doors = findDoors(true)
                print("[Event] auto knock: " .. #doors .. " doors ready")
            end)
        end
    end,
})
totGroup:AddButton({
    Text = "Scan for doors",
    Func = function()
        local doors = findDoors(true)
        print("[Event] door scan: " .. #doors .. " candidates")
        Library:Notify(#doors .. " door candidates (see console)")
        if doorCountLabel then pcall(function() doorCountLabel:SetText("Doors found: " .. #doors) end) end
    end,
})
totGroup:AddButton({
    Text = "Talk to event NPC (get cursed)",
    Func = function()
        local fn = ReplicatedStorage:FindFirstChild("Function")
        if not fn then return end
        task.spawn(function()
            local ok, res = pcall(function() return fn:InvokeServer("NPC", {"TrickOrTreat"}) end)
            print("[Event] NPC TrickOrTreat -> ok=" .. tostring(ok) .. " result=" .. tostring(res))
            Library:Notify("NPC: " .. tostring(res))
        end)
    end,
})
doorCountLabel = totGroup:AddLabel("Doors found: ? (run a scan in Arcadia)")
candyLabel = totGroup:AddLabel("Candy earned: 0")
totGroup:AddLabel("Auto Knock teleports door to door firing the Knock remote. The trick curse can kill you - the loop waits out respawns automatically.", true)

-- candy counter (rides the UI chat events)
task.spawn(function()
    local ev = ReplicatedStorage:WaitForChild("Event", 10)
    if not ev then return end
    ev.OnClientEvent:Connect(function(...)
        local a1, a2 = ...
        if typeof(a1) == "string" and a1 == "UI" and typeof(a2) == "table"
            and a2[1] == "Chat" and a2[2] == "CurrencyObtained" and a2[3] == "Candy" then
            candyTotal = candyTotal + (tonumber(a2[4]) or 0)
            if candyLabel then pcall(function() candyLabel:SetText("Candy earned: " .. candyTotal) end) end
        end
    end)
end)

-- auto knock loop: FOLLOW THE ARROW first (it always points at the live next
-- door, even ones our door scan can't see through streaming). Fall back to
-- active-door tracking, then a sequential sweep.
local function knockRec(rec, hrp)
    hrp.CFrame = CFrame.new(rec.pos + Vector3.new(0, 4, 0))
    local knocked = false
    if rec.prompt and fireproximityprompt then
        knocked = pcall(fireproximityprompt, rec.prompt)
    end
    if not knocked then
        local r = getTrickRemote()
        if r then r:FireServer("Knock") end
    end
end

local function knockAt(pos, hrp)
    hrp.CFrame = CFrame.new(pos + Vector3.new(0, 4, 0))
    -- use a prompt from the door cache if one is near this spot
    local best, bd = nil, 25
    for _, rec in ipairs(doorCache) do
        local d = (rec.pos - pos).Magnitude
        if d < bd then best, bd = rec, d end
    end
    local knocked = false
    if best and best.prompt and fireproximityprompt then
        knocked = pcall(fireproximityprompt, best.prompt)
    end
    if not knocked then
        local r = getTrickRemote()
        if r then r:FireServer("Knock") end
    end
end

task.spawn(function()
    while not Library.Unloaded do
        task.wait(0.4)
        if autoKnock then
            local char, hrp = getChar()
            local waited = 0
            while not hrp and autoKnock and waited < 20 do
                task.wait(0.5)
                waited = waited + 0.5
                char, hrp = getChar()
            end
            if autoKnock and hrp then
                -- mode 1: follow the arrow (points at the live next door)
                local apos = arrowTargetPos()
                if apos then
                    knockAt(apos, hrp)
                    statusText = "event: following the arrow"
                    local t0 = os.clock()
                    while autoKnock and os.clock() - t0 < 8 do
                        task.wait(0.15)
                        local np = arrowTargetPos()
                        if np and (np - apos).Magnitude > 8 then break end
                    end
                else
                    local doors = findDoors(false)
                    if #doors == 0 then
                        statusText = "event: no doors/arrow found"
                        task.wait(3)
                    else
                        local active = findActiveDoor(doors)
                        if active then
                            knockRec(active, hrp)
                            statusText = "event: knocked active door"
                            local t0 = os.clock()
                            while autoKnock and os.clock() - t0 < 8 do
                                task.wait(0.15)
                                local nxt = findActiveDoor(doors)
                                if nxt and (nxt ~= active or os.clock() - t0 > 2) then break end
                            end
                        else
                            -- fallback: sequential sweep
                            for i, rec in ipairs(doors) do
                                if not autoKnock then break end
                                local c2, h2 = getChar()
                                local w2 = 0
                                while not h2 and autoKnock and w2 < 20 do
                                    task.wait(0.5)
                                    w2 = w2 + 0.5
                                    c2, h2 = getChar()
                                end
                                if not autoKnock or not h2 then break end
                                knockRec(rec, h2)
                                statusText = "event: knocking door " .. i .. "/" .. #doors
                                task.wait(0.8)
                            end
                            if autoKnock then task.wait(2) end
                        end
                    end
                end
            end
        end
    end
end)

-- EVENT SHOP
local shopGroup = Tabs.Event:AddRightGroupbox("Event Shop")
local shopDD = nil
local shopItemMap = {} -- label -> {folder, item}
local function scanShops()
    shopItemMap = {}
    local labels = {}
    pcall(function()
        for _, d in ipairs(workspace:GetDescendants()) do
            if d:IsA("Folder") and d.Name == "Shop" then
                for _, item in ipairs(d:GetChildren()) do
                    local label = item.Name
                    if not shopItemMap[label] then
                        shopItemMap[label] = { folder = d, item = item }
                        table.insert(labels, label)
                    end
                end
            end
        end
    end)
    table.sort(labels)
    if shopDD then pcall(function() shopDD:SetValues(labels) end) end
    print("[Event] shop scan: " .. #labels .. " items")
    return labels
end
shopDD = shopGroup:AddDropdown("EventShopDD", {
    Text = "Item",
    Values = {},
    Searchable = true,
    MaxVisibleDropdownItems = 12,
    Callback = function(v) end,
})
shopGroup:AddButton({ Text = "Scan shop", Func = scanShops })
shopGroup:AddButton({
    Text = "Buy selected",
    Func = function()
        local sel = shopDD and shopDD.Value
        local rec = sel and shopItemMap[sel]
        if not rec then
            Library:Notify("Pick an item first")
            return
        end
        local fn = ReplicatedStorage:FindFirstChild("Function")
        if not fn then return end
        task.spawn(function()
            local ok, res = pcall(function() return fn:InvokeServer("Shop", {"BuyItem", rec.folder, rec.item}) end)
            print("[Event] buy " .. sel .. " -> ok=" .. tostring(ok) .. " result=" .. tostring(res))
            Library:Notify("Buy " .. sel .. ": " .. tostring(res))
        end)
    end,
})
shopGroup:AddLabel("Captured remote: Shop {BuyItem, folder, item}. Auto-buy loop once costs/currency are confirmed.", true)

-- AUTO VEL FARM: knock for candy -> buy Vel Crystals -> UseItem them (1M vel each)
local autoVel = false
shopGroup:AddToggle("AutoVelFarm", {
    Text = "Auto Vel Farm (buy + use crystals)",
    Default = false,
    Callback = function(v) autoVel = v end,
})
task.spawn(function()
    while not Library.Unloaded do
        task.wait(3)
        if autoVel then
            pcall(function()
                local fn = ReplicatedStorage:FindFirstChild("Function")
                if not fn then return end
                -- use every Vel Crystal currently in the inventory
                local inv = getInventory()
                if inv then
                    for _, it in ipairs(inv:GetChildren()) do
                        if it.Name == "Vel Crystal" then
                            task.spawn(function()
                                local ok, res = pcall(function() return fn:InvokeServer("Equipment", {"UseItem", it, 1}) end)
                                print("[Event] used Vel Crystal -> ok=" .. tostring(ok) .. " res=" .. tostring(res))
                            end)
                        end
                    end
                end
                -- and buy one more if the shop has them
                if next(shopItemMap) == nil then scanShops() end
                local rec = shopItemMap["Vel Crystal"]
                if rec then
                    task.spawn(function()
                        local ok, res = pcall(function() return fn:InvokeServer("Shop", {"BuyItem", rec.folder, rec.item}) end)
                        if ok and res == true then print("[Event] auto-bought Vel Crystal") end
                    end)
                end
            end)
        end
    end
end)

----------------------------------------------------------------
-- THE BETWEEN TAB (Wave Defense - wiki research Dec 2026)
-- 100 waves/run. Lives: Normal 3, Hard 2, Elite 1 (Elite needs a key from
-- daily quests, 2/day). Bosses at waves 25/50/75/100, 80-250M HP. Built for
-- parties of 4-8 at Lv 80+ - we run it solo via Kill Aura + Boss Cycle +
-- high hover (most boss attacks are ground-based and miss a floating target).
----------------------------------------------------------------
local betweenGroup = Tabs.Between:AddLeftGroupbox("Solo Mode")
betweenGroup:AddToggle("BetweenSolo", {
    Text = "The Between Solo Mode",
    Default = false,
    Callback = function(v)
        T.BetweenSolo = v
        pcall(function() Library.Toggles.KillAura:SetValue(v) end)
        pcall(function() Library.Toggles.BossCycle:SetValue(v) end)
        if v then
            T.HoverHeight = 20
            T.AutoTravel = true
        end
        statusText = v and "between: solo mode armed" or "between: solo mode off"
        print("[Between] solo mode " .. (v and "ON - kill aura + boss cycle + hover 20" or "off"))
    end,
})
betweenGroup:AddLabel("Enables Kill Aura + Boss Cycle together and sets hover to max. Boss Cycle hunts the highest-value living target each wave automatically - bosses, then named mobs, then trash.", true)
betweenGroup:AddButton({
    Text = "Underfloor mode (boss's feet)",
    Func = function()
        T.HoverHeight = -6
        pcall(function() Library.Options.HoverHeight:SetValue(-6) end)
        statusText = "between: underfloor -6"
        print("[Between] underfloor mode: hover -6 (tune the Hover Height slider)")
    end,
})
local blackoutOrb = nil -- cached light part (declared before use below)
local soulTouchUntil = 0
betweenGroup:AddToggle("BlackoutHelper", {
    Text = "Blackout Helper (stand in the light)",
    Default = false,
    Callback = function(v)
        T.Blackout = v
        blackoutOrb = nil
        print("[Between] blackout helper " .. (v and "ON" or "off"))
    end,
})
betweenGroup:AddToggle("BlinkDodge", {
    Text = "Blink Dodge (homing projectiles)",
    Default = false,
    Callback = function(v)
        T.Blink = v
        print("[Between] blink dodge " .. (v and "ON" or "off"))
    end,
})
betweenGroup:AddLabel("BLINK DODGE: every third of a second you teleport to a new random spot on a ring around the current target (at your current hover height). Vaelith's homing rift orbs only live 1.5s - they chase where you WERE and die empty. Run it against bosses that shoot heat-seekers; the aura's 30-stud range still reaches from the ring. Stacks with underfloor.", true)
betweenGroup:AddLabel("BLACKOUT WAVE: souls only count when both you AND the mob are in the light when it dies. The helper parks you dead-center in the orb; Kill Aura kills the mobs that reach the light - that's the whole recipe. Leave it on for the run - it only takes over when an orb exists.", true)

----------------------------------------------------------------
-- blackout helper: find the light orb (souls count when the mob dies
-- while you stand in the light - no pickups to touch)
----------------------------------------------------------------
local function findBlackoutOrb()
    local best, bestDist = nil, math.huge
    local char, hrp = getChar()
    if not hrp then return nil end
    pcall(function()
        for _, d in ipairs(workspace:GetDescendants()) do
            if d:IsA("BasePart") and d.Transparency < 1 then
                local lit = false
                local pl = d:FindFirstChildOfClass("PointLight")
                    or d:FindFirstChildOfClass("SpotLight")
                    or d:FindFirstChildOfClass("SurfaceLight")
                if pl and pl.Brightness >= 0.8 and pl.Range >= 8 then lit = true end
                if d.Material == Enum.Material.Neon and d.Shape == Enum.PartType.Ball
                    and d.Size.Magnitude <= 40 then lit = true end
                if lit then
                    local dist = (d.Position - hrp.Position).Magnitude
                    if dist < bestDist and dist < 250 then
                        best, bestDist = d, dist
                    end
                end
            end
        end
    end)
    return best
end
task.spawn(function()
    while not Library.Unloaded do
        task.wait(1)
        if T.Blackout then
            if not blackoutOrb or not blackoutOrb.Parent then
                blackoutOrb = findBlackoutOrb()
                if blackoutOrb then
                    print("[Between] blackout light orb found: " .. blackoutOrb.Name)
                end
            end
        end
    end
end)
betweenGroup:AddButton({
    Text = "Go to Helmfirth (entry)",
    Func = function()
        travelToFloor(566212942)
    end,
})
betweenGroup:AddLabel("Enter from the Wave Defense Forge in Helmfirth. Elite runs need an Elite Waves Key (daily quests give 2 per day). The hub's Floor Travel learns The Between's place ID automatically the first time you enter.", true)

local bwGroup = Tabs.Between:AddLeftGroupbox("Boss Cheat Sheet")
bwGroup:AddLabel("Wave 25 - Vaelith, the Riftborn: homing rift orbs. Hover high and keep moving.", true)
bwGroup:AddLabel("Wave 50 - Aegor, Warden of the Deep (80-96M HP): ground slam + floor spikes. Hover 20 dodges both.", true)
bwGroup:AddLabel("Wave 75 - Nythrane, the Hollow Flame: fire orbs up to 50 studs, 2s fuse. Stay off the floor.", true)
bwGroup:AddLabel("Wave 100 - Rubricatus, Sentinel of Order (190-250M HP): Nuke covers the WHOLE floor - stand behind a pillar, between you and him. Sidestep his 100-stud combo finisher. Late-fight lasers/spikes/stones all hit hard; hover and keep pillars between you.", true)

local bswGroup = Tabs.Between:AddRightGroupbox("Special Waves Cheat Sheet")
bswGroup:AddLabel("Special waves roll: Lava 20%, Horde 19%, Blackout 17%, Meme 14%, Wisp 11%, Tempest 8%, Rift 6%, Bob 5%. A banner names the wave - read it and reposition. Hovering above the arena dodges most floor effects (lava, spikes, lightning strikes). Horde just means kill faster. Clearing one pays bonus Floor Remnants (338/750/1688 by difficulty).", true)
bswGroup:AddLabel("Lives are shared: Normal 3, Hard 2, Elite 1. Dying twice solo on Normal ends the run - the anti-AFK keeps the session alive between waves.", true)
bswGroup:AddLabel("Rewards: Floor Remnants (~8.5k Normal run), Catalyst Runes, shards, and boss weapon drops (Tribute-tier from wave 75/100 bosses). Spend remnants at the Wave Defense Forge / Remnants Merchant.", true)

----------------------------------------------------------------
-- UPGRADER TAB
-- captured payload: Event:FireServer("Equipment", {"Upgrade", item, 4, 0})
-- server confirms via: Event.OnClientEvent("UI", {1="Upgrade", 2="UpgradeCompleted", ...})
----------------------------------------------------------------
local upgGroup = Tabs.Upgrader:AddLeftGroupbox("Upgrade Item")
local upgradeItemName = ""
local autoUpgrade = false
local upgradeCount = 0
local upgDD = nil
local upgCountLabel = nil
local autoUpgToggle = nil

local function findInvItem(name)
    local inv = getInventory()
    if not inv then return nil end
    for _, it in ipairs(inv:GetChildren()) do
        if it.Name == name and not it:FindFirstChild("Count") then return it end
    end
    return nil
end

local function fireUpgrade(item)
    local ev = ReplicatedStorage:FindFirstChild("Event")
    if ev then ev:FireServer("Equipment", {"Upgrade", item, 4, 0}) end
end

local function refreshUpgradeItems()
    local inv = getInventory()
    local names = {}
    if inv then
        for _, it in ipairs(inv:GetChildren()) do
            if not it:FindFirstChild("Count") and not isEquippedItem(it) then
                if not table.find(names, it.Name) then table.insert(names, it.Name) end
            end
        end
    end
    table.sort(names)
    if upgDD then
        pcall(function() upgDD:SetValues(names) end)
    end
    return names
end

upgDD = upgGroup:AddDropdown("UpgradeItemDD", {
    Text = "Item",
    Values = {},
    Searchable = true,
    MaxVisibleDropdownItems = 12,
    Callback = function(v)
        upgradeItemName = v or ""
        pcall(function() upgDD:CloseDropdown() end)
    end,
})
upgGroup:AddButton({ Text = "Refresh item list", Func = refreshUpgradeItems })
upgGroup:AddButton({
    Text = "Upgrade Selected Once",
    Func = function()
        if upgradeItemName == "" then
            Library:Notify("Pick an item first")
            return
        end
        local it = findInvItem(upgradeItemName)
        if it then
            fireUpgrade(it)
            print("[Upgrader] upgrade sent: " .. upgradeItemName)
        else
            Library:Notify("Item not found in inventory - refresh the list")
        end
    end,
})
autoUpgToggle = upgGroup:AddToggle("AutoUpgrade", {
    Text = "Auto Upgrade (selected item)",
    Default = false,
    Callback = function(v) autoUpgrade = v end,
})
upgCountLabel = upgGroup:AddLabel("Upgrades completed: 0")
upgGroup:AddLabel("Works from any floor - replays the blacksmith upgrade remote. Crystals are consumed as normal, so watch your stock.", true)
task.delay(3, refreshUpgradeItems)

-- EXPLOIT LAB: race-condition experiments against the Equipment remote.
-- Theory: the server validates "item exists" per request; concurrent invokes
-- sent before the first response lands may all pass validation (classic dupe).
local labGroup = Tabs.Upgrader:AddRightGroupbox("Exploit Lab")
local labDD = nil
local function labRefresh()
    local names = {}
    local inv = getInventory()
    if inv then
        for _, it in ipairs(inv:GetChildren()) do
            if not table.find(names, it.Name) then table.insert(names, it.Name) end
        end
    end
    table.sort(names)
    if labDD then pcall(function() labDD:SetValues(names) end) end
    return names
end
local function labItem()
    local name = labDD and labDD.Value
    if not name or name == "" then return nil end
    local inv = getInventory()
    if not inv then return nil end
    for _, it in ipairs(inv:GetChildren()) do
        if it.Name == name then return it end
    end
    return nil
end
local function fireEquipment(payload)
    local fn = ReplicatedStorage:FindFirstChild("Function")
    if not fn then return false, "no Function" end
    return pcall(function() return fn:InvokeServer("Equipment", payload) end)
end
labDD = labGroup:AddDropdown("LabItemDD", {
    Text = "Lab item (test junk!)",
    Values = {},
    Searchable = true,
    MaxVisibleDropdownItems = 12,
    Callback = function(v) end,
})
labGroup:AddButton({ Text = "Refresh lab items", Func = labRefresh })
labGroup:AddButton({
    Text = "Race: UseItem x3 (same item)",
    Func = function()
        local it = labItem()
        if not it then Library:Notify("Pick a lab item first") return end
        print("[Lab] UseItem x3 race on " .. it.Name)
        for i = 1, 3 do
            task.spawn(function()
                local ok, res = fireEquipment({"UseItem", it, 1})
                print("[Lab] race UseItem #" .. i .. " -> ok=" .. tostring(ok) .. " res=" .. tostring(res))
            end)
        end
    end,
})
labGroup:AddButton({
    Text = "Race: UseItem + Dismantle",
    Func = function()
        local it = labItem()
        if not it then Library:Notify("Pick a lab item first") return end
        print("[Lab] UseItem+Dismantle race on " .. it.Name)
        task.spawn(function()
            local ok, res = fireEquipment({"UseItem", it, 1})
            print("[Lab] race UseItem -> ok=" .. tostring(ok) .. " res=" .. tostring(res))
        end)
        task.spawn(function()
            local ok, res = fireEquipment({"Dismantle", {it}})
            print("[Lab] race Dismantle -> ok=" .. tostring(ok) .. " res=" .. tostring(res))
        end)
    end,
})
labGroup:AddButton({
    Text = "Race: Upgrade + Dismantle",
    Func = function()
        local it = labItem()
        if not it then Library:Notify("Pick a lab item first") return end
        print("[Lab] Upgrade+Dismantle race on " .. it.Name)
        task.spawn(function()
            local ok, res = fireEquipment({"Upgrade", it, 4, 0})
            print("[Lab] race Upgrade -> ok=" .. tostring(ok) .. " res=" .. tostring(res))
        end)
        task.spawn(function()
            local ok, res = fireEquipment({"Dismantle", {it}})
            print("[Lab] race Dismantle -> ok=" .. tostring(ok) .. " res=" .. tostring(res))
        end)
    end,
})
labGroup:AddButton({
    Text = "UseItem count: 99 (own 1)",
    Func = function()
        local it = labItem()
        if not it then Library:Notify("Pick a lab item first") return end
        local fn = ReplicatedStorage:FindFirstChild("Function")
        if not fn then return end
        print("[Lab] UseItem x99 on " .. it.Name .. " (vel/crystal count before, please)")
        task.spawn(function()
            local ok, res = pcall(function() return fn:InvokeServer("Equipment", {"UseItem", it, 99}) end)
            print("[Lab] UseItem x99 -> ok=" .. tostring(ok) .. " res=" .. tostring(res))
        end)
    end,
})
labGroup:AddButton({
    Text = "UseItem count: -5 (un-dupe?)",
    Func = function()
        local it = labItem()
        if not it then Library:Notify("Pick a lab item first") return end
        local fn = ReplicatedStorage:FindFirstChild("Function")
        if not fn then return end
        print("[Lab] UseItem x-5 on " .. it.Name)
        task.spawn(function()
            local ok, res = pcall(function() return fn:InvokeServer("Equipment", {"UseItem", it, -5}) end)
            print("[Lab] UseItem x-5 -> ok=" .. tostring(ok) .. " res=" .. tostring(res))
        end)
    end,
})
labGroup:AddButton({
    Text = "Race: Delete + UseItem",
    Func = function()
        local it = labItem()
        if not it then Library:Notify("Pick a lab item first") return end
        print("[Lab] Delete+UseItem race on " .. it.Name)
        task.spawn(function()
            local ok, res = fireEquipment({"UseItem", it, 1})
            print("[Lab] race UseItem -> ok=" .. tostring(ok) .. " res=" .. tostring(res))
        end)
        task.spawn(function()
            local ok, res = fireEquipment({"Delete", it})
            print("[Lab] race Delete -> ok=" .. tostring(ok) .. " res=" .. tostring(res))
        end)
    end,
})
labGroup:AddButton({
    Text = "Dump profile + inventory",
    Func = function()
        local prof = ReplicatedStorage:FindFirstChild("Profiles")
        prof = prof and prof:FindFirstChild(LocalPlayer.Name)
        if not prof then
            print("[Lab] no profile found")
            return
        end
        local out = {}
        for _, c in ipairs(prof:GetChildren()) do
            local extra = ""
            if c:IsA("Folder") then
                extra = " {" .. #c:GetChildren() .. " children: "
                local names = {}
                for i, cc in ipairs(c:GetChildren()) do
                    if i > 12 then break end
                    table.insert(names, cc.Name .. "(" .. cc.ClassName .. ")")
                end
                extra = extra .. table.concat(names, ", ") .. "}"
            end
            table.insert(out, c.Name .. " (" .. c.ClassName .. ")" .. extra)
        end
        print("[Lab] profile folders:\n" .. table.concat(out, "\n"))
        Library:Notify("Profile dumped to console")
    end,
})
labGroup:AddLabel("Each button fires concurrent Equipment invokes on one item to probe server-side race conditions. Test with cheap items; if a result doubles your vel/crystals, we found a dupe vector.", true)

-- TRADE LAB
-- captured surface: Function:InvokeServer("Trade","Request",{player}) and
-- Event:FireServer("Trade", op, args) with op in RequestAccept/RequestDecline/
-- TradeCancel/TradeConfirm/TradeAccept/TradeAddItem/TradeRemoveItem/
-- TradeChangeCurrency. The client clamps currency to your vel + 10% fee -
-- the server receives the raw number.
local tradeGroup = Tabs.Upgrader:AddRightGroupbox("Trade Lab")
local tradePartnerDD = nil
local function tradePartner()
    local name = tradePartnerDD and tradePartnerDD.Value
    if not name or name == "" then return nil end
    return Players:FindFirstChild(name)
end
local function refreshTradePartners()
    local names = {}
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then table.insert(names, p.Name) end
    end
    table.sort(names)
    if tradePartnerDD then pcall(function() tradePartnerDD:SetValues(names) end) end
    return names
end
tradePartnerDD = tradeGroup:AddDropdown("TradePartnerDD", {
    Text = "Trade partner",
    Values = {}, Searchable = true, MaxVisibleDropdownItems = 10,
    Callback = function(v) end,
})
tradeGroup:AddButton({ Text = "Refresh partners", Func = refreshTradePartners })
tradeGroup:AddButton({
    Text = "Request trade",
    Func = function()
        local p = tradePartner()
        if not p then Library:Notify("Pick a partner first") return end
        local fn = ReplicatedStorage:FindFirstChild("Function")
        if not fn then return end
        task.spawn(function()
            local ok, res = pcall(function() return fn:InvokeServer("Trade", "Request", {p}) end)
            print("[Trade] request " .. p.Name .. " -> ok=" .. tostring(ok) .. " res=" .. tostring(res))
        end)
    end,
})
tradeGroup:AddButton({
    Text = "Add lab item to trade",
    Func = function()
        local it = labItem()
        if not it then Library:Notify("Pick a lab item first") return end
        local ev = ReplicatedStorage:FindFirstChild("Event")
        if ev then
            ev:FireServer("Trade", "TradeAddItem", {it})
            print("[Trade] added " .. it.Name .. " to trade")
        end
    end,
})
tradeGroup:AddButton({
    Text = "Remove lab item from trade",
    Func = function()
        local it = labItem()
        if not it then Library:Notify("Pick a lab item first") return end
        local ev = ReplicatedStorage:FindFirstChild("Event")
        if ev then
            ev:FireServer("Trade", "TradeRemoveItem", {it})
            print("[Trade] removed " .. it.Name .. " from trade")
        end
    end,
})
local tradeCurrencyValue = 0
tradeGroup:AddInput("TradeCurrencyInput", {
    Text = "Offer vel (raw)",
    Default = "0", Numeric = true, Finished = true, Placeholder = "e.g. 1000000",
    Callback = function(txt)
        tradeCurrencyValue = tonumber(tostring(txt)) or 0
    end,
})
tradeGroup:AddButton({
    Text = "Set trade currency",
    Func = function()
        if tradeCurrencyValue == 0 then
            Library:Notify("Enter a vel amount first")
            return
        end
        local ev = ReplicatedStorage:FindFirstChild("Event")
        if ev then
            ev:FireServer("Trade", "TradeChangeCurrency", {math.floor(tradeCurrencyValue)})
            print("[Trade] currency set to " .. math.floor(tradeCurrencyValue))
        end
    end,
})
tradeGroup:AddButton({
    Text = "PROBE: offer -1000000 vel",
    Func = function()
        local ev = ReplicatedStorage:FindFirstChild("Event")
        if ev then
            ev:FireServer("Trade", "TradeChangeCurrency", {-1000000})
            print("[Trade] currency probe: -1000000 (partner pays US?)")
        end
    end,
})
tradeGroup:AddButton({
    Text = "PROBE: offer 999999999 vel",
    Func = function()
        local ev = ReplicatedStorage:FindFirstChild("Event")
        if ev then
            ev:FireServer("Trade", "TradeChangeCurrency", {999999999})
            print("[Trade] currency probe: 999999999 (beyond balance)")
        end
    end,
})
tradeGroup:AddButton({
    Text = "Confirm trade",
    Func = function()
        local ev = ReplicatedStorage:FindFirstChild("Event")
        if ev then ev:FireServer("Trade", "TradeConfirm", {}) end
    end,
})
tradeGroup:AddButton({
    Text = "Accept trade",
    Func = function()
        local ev = ReplicatedStorage:FindFirstChild("Event")
        if ev then ev:FireServer("Trade", "TradeAccept", {}) end
    end,
})
tradeGroup:AddButton({
    Text = "Cancel trade",
    Func = function()
        local ev = ReplicatedStorage:FindFirstChild("Event")
        if ev then ev:FireServer("Trade", "TradeCancel", {}) end
    end,
})
tradeGroup:AddLabel("Full remote control of trades. The client normally clamps your vel offer to your balance - the PROBE buttons send raw amounts to test whether the server re-checks. Requires a partner player.", true)

task.spawn(function()
    local ev = ReplicatedStorage:WaitForChild("Event", 10)
    if not ev then return end
    ev.OnClientEvent:Connect(function(...)
        local a1, a2 = ...
        if typeof(a1) == "string" and a1 == "UI" and typeof(a2) == "table" and a2[1] == "Upgrade" then
            upgradeCount = upgradeCount + 1
            if upgCountLabel then
                pcall(function() upgCountLabel:SetText("Upgrades completed: " .. upgradeCount) end)
            end
            print("[Upgrader] server response: " .. tostring(a2[2]))
        end
    end)
end)

-- auto upgrade loop: fires every 1.2s while enabled; stops itself if the
-- item vanishes from the inventory
task.spawn(function()
    while not Library.Unloaded do
        task.wait(1.2)
        if autoUpgrade and upgradeItemName ~= "" then
            local it = findInvItem(upgradeItemName)
            if it then
                fireUpgrade(it)
            else
                autoUpgrade = false
                pcall(function() autoUpgToggle:SetValue(false) end)
                Library:Notify("Item no longer in inventory - auto upgrade off")
            end
        end
    end
end)

----------------------------------------------------------------
-- DROP LOG TAB (color-coded by rarity)
----------------------------------------------------------------
local dropGroup = Tabs.Drops:AddLeftGroupbox("Drops this session")
local dropLabels = {}
local dropLabelDefaultSize = nil
local dropDirty = false
local function getDropLabel(i)
    if dropLabels[i] then return dropLabels[i] end
    local l = dropGroup:AddLabel(" ")
    if not dropLabelDefaultSize and l.TextLabel then
        dropLabelDefaultSize = l.TextLabel.Size
    end
    dropLabels[i] = l
    return l
end
local function redrawDropLog()
    local total = math.min(#dropLog, 30) + 1
    for i = 1, total do
        local l = getDropLabel(i)
        if l.TextLabel then
            l.TextLabel.Size = dropLabelDefaultSize or UDim2.new(1, -4, 0, 14)
        end
        if i == 1 then
            l:SetText("Total: " .. #dropLog .. " drops")
        else
            local e = dropLog[i - 1]
            l:SetText(string.format("[%s] %s  (%s)", e.time, e.name, e.rarity))
            if l.TextLabel then
                l.TextLabel.TextColor3 = RARITY_COLORS[(e.rarity or "?"):lower()] or Color3.fromRGB(255, 255, 255)
            end
        end
    end
    -- collapse spare pool rows so they take no space
    for i = total + 1, #dropLabels do
        local l = dropLabels[i]
        pcall(function()
            l.TextLabel.Text = ""
            l.TextLabel.Size = UDim2.new(1, -4, 0, 0)
        end)
    end
end
dropLogUI = function(force)
    if force then
        pcall(redrawDropLog)
    else
        dropDirty = true
    end
end
dropGroup:AddButton({
    Text = "Clear log",
    Func = function()
        dropLog = {}
        dropLogUI(true)
    end,
})
redrawDropLog()
-- redraw at most once a second, only when the log actually changed, and only
-- while the Drops tab is on screen (constant redraws while farming kept
-- dragging the menu back onto this tab)
task.spawn(function()
    while not Library.Unloaded do
        task.wait(1)
        if dropDirty then
            local visible = true
            pcall(function()
                visible = (not Tabs.Drops.Frame) or Tabs.Drops.Frame.Visible == true
            end)
            if visible then
                dropDirty = false
                pcall(redrawDropLog)
            end
        end
    end
end)

-- drop scanner: notifications often UPDATE an existing label's .Text instead of
-- creating a new one, so poll all visible labels for rarity keywords
task.spawn(function()
    local seen = {}
    while not Library.Unloaded do
        pcall(function()
            local pg = LocalPlayer:FindFirstChildOfClass("PlayerGui")
            if pg then
                local now = os.clock()
                for _, d in ipairs(pg:GetDescendants()) do
                    if d:IsA("TextLabel") and type(d.Text) == "string" and #d.Text > 3
                        and not (Library.ScreenGui and d:IsDescendantOf(Library.ScreenGui)) then
                        local txt = d.Text
                        local low = " " .. txt:lower():gsub("%s+", " ") .. " "
                        for _, r in ipairs(RARITY_ORDER) do
                            if low:find(" " .. r, 1, true) then
                                local trimmed = txt:lower():gsub("^%s+", ""):gsub("%s+$", "")
                                if trimmed == r then
                                    break -- bare rarity tag (tooltip), not a drop
                                end
                                local lastSeen = seen[txt] or 0
                                if now - lastSeen > 20 then
                                    seen[txt] = now
                                    recordDrop(txt, RARITIES[r])
                                    if T.RemoteLog then print("[GuiScan] " .. txt) end
                                else
                                    seen[txt] = now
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

----------------------------------------------------------------
-- UI SETTINGS TAB
----------------------------------------------------------------
local menuGroup = Tabs.UISettings:AddLeftGroupbox("Menu")
menuGroup:AddLabel("Open / close the menu with RightShift (built-in keybind).", true)
menuGroup:AddToggle("AntiAFK", {
    Text = "Anti-AFK (block idle kick)",
    Default = true,
    Callback = function(v) T.AntiAfk = v end,
})
-- reset Roblox's idle timer the moment it starts: capture controller and
-- nudge, so the 20-minute kick never fires (works while paused too)
LocalPlayer.Idled:Connect(function()
    if T.AntiAfk == false then return end
    pcall(function()
        VirtualUser:CaptureController()
        VirtualUser:ClickButton2(Vector2.new())
        task.wait(2)
        VirtualUser:ClickButton2(Vector2.new())
    end)
end)

local debugGroup = Tabs.UISettings:AddLeftGroupbox("Debug")
debugGroup:AddToggle("RemoteLog", {
    Text = "Remote Logger (prints to console)",
    Default = false,
    Callback = function(v) T.RemoteLog = v end,
})
debugGroup:AddToggle("QuietLog", {
    Text = "Quiet Log (hide mob/combat spam)",
    Default = true,
    Callback = function(v) T.QuietLog = v end,
})

local themeGroup = Tabs.UISettings:AddLeftGroupbox("Theme")
themeGroup:AddToggle("RGBAccent", {
    Text = "Rainbow Text + Accent",
    Default = true,
    Callback = function(v)
        T.RGBOn = v
        if not v then
            pcall(function()
                Library.AccentColor = DEFAULT_ACCENT
                Library.AccentColorDark = DEFAULT_ACCENT_DARK
                Library.FontColor = DEFAULT_FONTCOLOR
                Library:UpdateColorsUsingRegistry()
            end)
        end
    end,
})
themeGroup:AddSlider("RGBSpeed", {
    Text = "Rainbow Speed",
    Default = 1.5, Min = 0.2, Max = 5, Rounding = 1,
    Callback = function(v) T.RGBSpeed = v end,
})

if okTM and ThemeManager then
    pcall(function()
        ThemeManager:SetLibrary(Library)
        ThemeManager:SetFolder("MajesticModzSB2Hub")
        ThemeManager:ApplyToTab(Tabs.UISettings)
    end)
end
if okSM and SaveManager then
    pcall(function()
        SaveManager:SetLibrary(Library)
        SaveManager:SetFolder("MajesticModzSB2Hub")
        SaveManager:IgnoreThemeSettings()
        SaveManager:SetIgnoreIndexes({ "MenuKeybind" })
        SaveManager:BuildConfigSection(Tabs.UISettings)
        SaveManager:LoadAutoloadConfig()
    end)
end

-- rainbow loop: flows every text label AND all accent elements (knobs,
-- sliders, section titles, selected dropdown values) through the hue
task.spawn(function()
    while not Library.Unloaded do
        if T.RGBOn then
            local hue = (tick() * T.RGBSpeed * 0.15) % 1
            local accent = Color3.fromHSV(hue, 0.75, 1)
            local text = Color3.fromHSV(hue, 0.45, 1)
            pcall(function()
                Library.AccentColor = accent
                Library.AccentColorDark = Library:GetDarkerColor(accent)
                Library.FontColor = text
                Library:UpdateColorsUsingRegistry()
            end)
        end
        task.wait(0.09)
    end
end)

-- force a layout pass on every tab once everything is built (fixes groupbox
-- columns staying collapsed in the top-left corner on some executors)
task.delay(0.5, function()
    for _, tab in pairs(Tabs) do
        pcall(function() tab:Resize() end)
    end
end)
task.delay(2.5, function()
    for _, tab in pairs(Tabs) do
        pcall(function() tab:Resize() end)
    end
end)

----------------------------------------------------------------
-- MOB DATA REFRESH (live + cached -> dropdowns)
----------------------------------------------------------------
local function refreshMobData()
    local pid = game.PlaceId
    local cache = mobCache[pid] or {}
    mobCache[pid] = cache

    -- merge live mobs into the cache
    for _, m in ipairs(listMobs()) do
        local entity = m:FindFirstChild("Entity")
        if entity and entity:FindFirstChild("Health") and not Players:GetPlayerFromCharacter(m) then
            local rec = cache[m.Name]
            if not rec then
                rec = {hp = 0, pos = nil, diff = nil}
                cache[m.Name] = rec
            end
            local diff = entity:FindFirstChild("Difficulty")
            if diff and diff.Value ~= "" then rec.diff = diff.Value end
            local h = mobHealth(m)
            if h > (rec.hp or 0) then rec.hp = h end
            local hrp = m:FindFirstChild("HumanoidRootPart")
            if hrp and mobHealth(m) > 0 then rec.pos = hrp.Position end
        end
    end

    -- classify: anything with a difficulty tag = Regular. Untagged
    -- ("boss record") mobs rank by HP: top one = Boss, rest = Mini Boss.
    local classMap = {}
    local bossRecs = {}
    for name, rec in pairs(cache) do
        if not rec.diff then table.insert(bossRecs, {name = name, hp = rec.hp or 0}) end
    end
    local hasNamedBoss = false
    for _, b in ipairs(bossRecs) do
        if b.name:lower():find("boss", 1, true) then
            classMap[b.name] = "Boss"
            hasNamedBoss = true
        end
    end
    local rest = {}
    for _, b in ipairs(bossRecs) do
        if not classMap[b.name] then table.insert(rest, b) end
    end
    table.sort(rest, function(a, b) return a.hp > b.hp end)
    if hasNamedBoss then
        for _, b in ipairs(rest) do classMap[b.name] = "Mini" end
    else
        if #rest > 0 then classMap[rest[1].name] = "Boss" end
        for i = 2, #rest do classMap[rest[i].name] = "Mini" end
    end

    -- build the three category lists (wiki classification wins; the HP-rank
    -- heuristic only fills in for floors the wiki table doesn't cover)
    local wikiCat = {}
    local wiki = WIKI_MOBS[pid]
    if wiki then
        for _, n in ipairs(wiki.regulars) do wikiCat[n] = "Regular" end
        for _, n in ipairs(wiki.minis) do wikiCat[n] = "Mini" end
        for _, n in ipairs(wiki.bosses) do wikiCat[n] = "Boss" end
    end
    bossCycleCat = wikiCat
    local lists = { Regular = {"All Mobs"}, Mini = {"All Mobs"}, Boss = {"All Mobs"} }
    for name, rec in pairs(cache) do
        local cls = wikiCat[name] or classMap[name] or (rec.diff and "Regular" or "Mini")
        if cls == "Boss" then
            table.insert(lists.Boss, name)
        elseif cls == "Mini" then
            table.insert(lists.Mini, name)
        else
            table.insert(lists.Regular, name)
        end
    end
    -- wiki-only names: never seen live on this floor yet (not streamed) -
    -- still listed so the menus show every boss right from spawn
    for name, cat in pairs(wikiCat) do
        if not cache[name] then table.insert(lists[cat], name) end
    end
    for _, k in ipairs({"Regular", "Mini", "Boss"}) do
        local body = {}
        for i = 2, #lists[k] do table.insert(body, lists[k][i]) end
        table.sort(body)
        for i, v in ipairs(body) do lists[k][i + 1] = v end
    end
    saveMobCache()

    -- push to dropdowns only when the contents actually changed
    -- (selectorDDs / tpDDs are created in order: 1=Regular, 2=Mini, 3=Boss)
    local catIndex = { Regular = 1, Mini = 2, Boss = 3 }
    for k, idx in pairs(catIndex) do
        local joined = table.concat(lists[k], "\1")
        if joined ~= lastLists[k] then
            lastLists[k] = joined
            pcall(function() selectorDDs[idx]:SetValues(lists[k]) end)
            pcall(function() tpDDs[idx]:SetValues(lists[k]) end)
        end
    end
end

-- portals: merge live scan into the cache, rebuild dropdown
local function refreshPortalData()
    local pid = game.PlaceId
    local cache = portalCache[pid] or {}
    portalCache[pid] = cache
    local counts = {}
    for _, d in ipairs(workspace:GetDescendants()) do
        if d:IsA("Model") and d.Name == "TeleportSystem" then
            local targetPart
            for _, c in ipairs(d:GetChildren()) do
                if c:IsA("BasePart") then
                    if c:FindFirstChild("TeleportSound") then targetPart = c break end
                    targetPart = targetPart or c
                end
            end
            if targetPart then
                local label
                local best, bestDist = nil, math.huge
                for _, m in ipairs(listMobs()) do
                    local mHrp = m:FindFirstChild("HumanoidRootPart")
                    if mHrp then
                        local dist = (targetPart.Position - mHrp.Position).Magnitude
                        if dist < bestDist then bestDist, best = dist, m.Name end
                    end
                end
                if best then
                    counts[best] = (counts[best] or 0) + 1
                    label = best .. " area"
                    if counts[best] > 1 then label = label .. " #" .. counts[best] end
                else
                    label = "Unknown area"
                end
                cache[label] = cache[label] or {pos = targetPart.Position}
                cache[label].pos = targetPart.Position
            end
        end
    end
    savePortalCache()
    local labels = {}
    for label in pairs(cache) do table.insert(labels, label) end
    table.sort(labels)
    pcall(function() portalDD:SetValues(labels) end)
end

-- initial + periodic refresh (mobs stream in after load)
task.spawn(function()
    task.wait(3)
    pcall(refreshMobData)
    pcall(refreshPortalData)
    task.wait(5)
    pcall(refreshMobData)
    while not Library.Unloaded do
        task.wait(15)
        pcall(refreshMobData)
        pcall(refreshPortalData)
        pcall(refreshUpgradeItems)
        if floorUI then pcall(floorUI) end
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

-- master pause key (rebindable from Main -> Hotkeys)
UserInput.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == T.ToggleKey then
        masterOn = not masterOn
        print("[SB2] master " .. (masterOn and "resumed" or "paused"))
    end
end)

-- menu open/close key: Linoria's built-in uses RIGHT shift / RIGHT ctrl, but
-- only when the game didn't process the key. Shift-lock and chat swallow it,
-- so we also handle the processed case ourselves (split so we never double-fire
-- with the built-in). LEFT shift toggles the menu only when shift-lock didn't.
UserInput.InputBegan:Connect(function(input, processed)
    if input.KeyCode == Enum.KeyCode.RightShift and processed then
        Library:Toggle()
    elseif input.KeyCode == Enum.KeyCode.LeftShift and not processed then
        Library:Toggle()
    end
end)

-- hover (+ auto travel + blink dodge)
local nextAutoTravel = 0
local nextBlink = 0
local blinkPos = nil
RunService.Heartbeat:Connect(function()
    if not (masterOn and (T.HoverFarm or T.BossCycle or T.Blackout or T.Blink)) then return end
    local ok, err = pcall(function()
        local char, hrp = getChar()
        if not hrp then return end
        if T.Blackout and blackoutOrb and blackoutOrb.Parent then
            hrp.CFrame = CFrame.new(blackoutOrb.Position + Vector3.new(0, 2, 0))
            hrp.AssemblyLinearVelocity = Vector3.zero
            return
        end
        if T.Blink then
            if os.clock() > nextBlink then
                nextBlink = os.clock() + 0.35
                local anchor
                if T.BossCycle and bossCycleTarget and isMob(bossCycleTarget.model) and bossCycleTarget.hrp then
                    anchor = bossCycleTarget.hrp.Position
                else
                    anchor = hrp.Position
                end
                local ang = math.random() * math.pi * 2
                local radius = 22 + math.random() * 6
                blinkPos = anchor + Vector3.new(
                    math.cos(ang) * radius, T.HoverHeight, math.sin(ang) * radius)
            end
            if blinkPos then
                hrp.CFrame = CFrame.new(blinkPos)
                hrp.AssemblyLinearVelocity = Vector3.zero
                return
            end
        end
        local target
        if T.BossCycle and bossCycleTarget and isMob(bossCycleTarget.model) then
            target = bossCycleTarget
        else
            target = pickTarget(hrp)
        end
        if target then
            hrp.CFrame = CFrame.new(
                target.hrp.Position + Vector3.new(0, T.HoverHeight, 0),
                target.hrp.Position)
            hrp.AssemblyLinearVelocity = Vector3.zero
        elseif T.AutoTravel and not T.BossCycle and T.TargetOnly ~= "" and os.clock() > nextAutoTravel then
            nextAutoTravel = os.clock() + 5
            statusText = "traveling to " .. T.TargetOnly .. "..."
            task.spawn(function() pcall(teleportToMob, T.TargetOnly) end)
        end
    end)
    if not ok then statusText = "hover err: " .. tostring(err):sub(1, 60) end
end)

-- BOSS CYCLE loop: polls live mobs 2.5x/sec, switches to the highest-priority
-- living target the instant it spawns. Bosses/minis get an instant teleport;
-- regulars are followed by hover only (no teleport spam between trash mobs).
task.spawn(function()
    while not Library.Unloaded do
        task.wait(0.4)
        if masterOn and T.BossCycle then
            local ok, err = pcall(function()
                local char, hrp = getChar()
                if not hrp then return end
                local pick = pickCycleMob(hrp)
                if not pick then
                    bossCycleTarget = nil
                    statusText = "boss cycle: waiting for spawns..."
                    return
                end
                local dead = not bossCycleTarget
                    or not isMob(bossCycleTarget.model)
                    or not bossCycleTarget.model.Parent
                local upgrade = not dead and pick.model ~= bossCycleTarget.model
                    and pick.prio > bossCycleTarget.prio
                if dead or upgrade then
                    bossCycleTarget = pick
                    if pick.cat ~= "Regular" then
                        streamAround(pick.hrp.Position)
                        hrp.CFrame = CFrame.new(
                            pick.hrp.Position + Vector3.new(0, T.HoverHeight, 0),
                            pick.hrp.Position)
                        statusText = "boss cycle: killing " .. pick.model.Name .. " (" .. pick.cat .. ")"
                    else
                        statusText = "boss cycle: farming mobs until respawn"
                    end
                end
            end)
            if not ok then statusText = "cycle err: " .. tostring(err):sub(1, 60) end
        else
            bossCycleTarget = nil
        end
    end
end)

-- attacks: hits ALL mobs in range, not just the nearest one
task.spawn(function()
    while not Library.Unloaded do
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
                        local mobs = findMobs(hrp.Position, false)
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
                            local now = os.clock()
                            while #recentHits > 0 and now - recentHits[1] > 5 do table.remove(recentHits, 1) end
                            statusText = string.format("attacking %d mob(s) x%d | %.1f hits/sec registered",
                                hitCount, T.HitsPerSwing, #recentHits / 5)
                        else
                            local t = mobs[1]
                            statusText = t and string.format("nearest %s at %.0fst (out of range)",
                                t.model.Name, t.dist) or "no mobs on this floor"
                        end
                    else
                        local t = pickTarget(hrp)
                        statusText = t and string.format("tracking %s (%d hp) - aura off",
                            t.model.Name, mobHealth(t.model)) or "no mobs in range"
                    end
                end
            else
                statusText = "paused (check Hotkeys)"
            end
        end)
        if not ok then
            statusText = "err: " .. tostring(err):sub(1, 60)
            print("[SB2] loop error: " .. tostring(err))
        end
        task.wait(T.AttackRate + math.random() * 0.02)
    end
end)

-- watermark / status readout
task.spawn(function()
    while not Library.Unloaded do
        Library:SetWatermark("MajesticModz'z SB2 Hub | " .. (masterOn and statusText or "PAUSED"))
        task.wait(0.4)
    end
end)

print("[MajesticModz SB2 Hub] v49 (Linoria UI) loaded OK - blink dodge + deeper underfloor.")
