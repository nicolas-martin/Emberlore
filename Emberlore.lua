-- Emberlore: one line on camp items and placed camp objects with the camp benefit they give,
-- worded like the game's "Camp Benefits" buff and scaled to your level.

local issecret = issecretvalue or function() return false end

-- Value at a level: steps are { belowLevel, value }, last is the max value (from the game's spell data)
local function at(level, steps, max)
    for _, s in ipairs(steps) do
        if level < s[1] then return s[2] end
    end
    return max
end

local BENEFITS = {
    ["Mana Well"] = function(l)
        return ("Regenerate %d mana every 5 sec."):format(at(l, { { 24, 10 }, { 34, 15 }, { 44, 20 }, { 54, 24 } }, 29))
    end,
    ["Sharpening Wheel"] = function(l)
        return ("Strength increased by %d."):format(at(l, { { 24, 6 }, { 38, 11 }, { 52, 20 } }, 34))
    end,
    ["Enchanted Lute"] = function(l)
        local armor = at(l, { { 10, 28 }, { 20, 71 }, { 30, 114 }, { 40, 163 }, { 50, 211 }, { 60, 260 } }, 308)
        return ("Armor increased by %d, all stats by 13 and all resistances by 22."):format(armor)
    end,
    ["Incense Candle"] = function(l)
        return ("Intellect increased by %d."):format(at(l, { { 14, 2 }, { 28, 6 }, { 42, 12 }, { 56, 18 } }, 25))
    end,
    ["Lodestone"] = function(l)
        return ("Melee attack power increased by %d."):format(at(l, { { 12, 12 }, { 22, 20 }, { 32, 32 }, { 42, 49 }, { 52, 67 } }, 90))
    end,
    ["First Aid Kit"] = function(l)
        return ("Stamina increased by %d."):format(at(l, { { 12, 3 }, { 24, 8 }, { 36, 21 }, { 48, 34 }, { 60, 45 } }, 56))
    end,
    ["Faction Banner"] = function(l)
        return ("Spirit increased by %d."):format(at(l, { { 40, 14 }, { 50, 19 }, { 60, 27 } }, 32))
    end,
    ["Camp Chair"] = function() return "Critical strike chance with all spells and attacks increased by 2%." end,
    ["Fish Bowl"] = function() return "Stats increased by 8%." end,
    ["Camp Tent"] = function() return "Rested experience increased to 5% of a level." end,
}

-- benefit = { item IDs (tiers 1-3), names of the items and placed objects }
-- Names marked * also exist in towns, so they only count near a camp.
local SOURCES = {
    ["Mana Well"]        = { { 279956, 279970, 279990 }, { "Mana Well", "Fermenter", "Alchemy Laboratory" } },
    ["Sharpening Wheel"] = { { 279944, 279988, 279955 }, { "Sharpening Wheel", "*Anvil", "Master Forge" } },
    ["Enchanted Lute"]   = { { 279976, 279985, 279987 }, { "Enchanted Lute", "Arcane Salvager", "Arcane Forge" } },
    ["Incense Candle"]   = { { 279962, 279964, 279947 }, { "Incense Candle", "Greenhouse", "Seed Hybridizer" } },
    ["Camp Tent"]        = { { 279978, 279941, 279945 }, { "Camp Tent", "*Tent", "*Tanning Rack", "Sewing Machine" } },
    ["Lodestone"]        = { { 279960, 279948, 279952 }, { "Lodestone", "Rock Garden", "Molten Foundry" } },
    ["Camp Chair"]       = { { 279979, 279969, 279938 }, { "Camp Chair", "*Chair", "Field Guide", "Trapper's Workbench" } },
    ["Faction Banner"]   = { { 279972, 279973, 279943, 279959 }, { "Faction Banner", "Horde Banner", "Alliance Banner", "*Spinning Wheel", "*Loom" } },
    ["First Aid Kit"]    = { { 279968, 279940, 279951 }, { "First Aid Kit", "Toxin Study", "Plague Doctor's Laboratory" } },
    ["Fish Bowl"]        = { { 279967, 279965, 279966 }, { "Fish Bowl", "Fishing Rack", "Fishing Hut" } },
}

local byItem, byName, generic = {}, {}, {}
for benefit, src in pairs(SOURCES) do
    for _, id in ipairs(src[1]) do byItem[id] = benefit end
    for _, n in ipairs(src[2]) do
        local isGeneric = n:sub(1, 1) == "*"
        if isGeneric then n = n:sub(2) end
        byName[n:lower()] = benefit
        generic[n:lower()] = isGeneric or nil
    end
end

EmberloreDB = EmberloreDB or {}
local learned = {} -- exact lines read from your Camp Benefits buff: benefit -> { text, level }
local nearCamp = false

local function level()
    local l = UnitLevel and UnitLevel("player")
    if type(l) ~= "number" or issecret(l) then return 60 end
    return l
end

local function line(benefit)
    local l, saved = level(), learned[benefit]
    local text = (saved and saved.level == l and saved.text) or BENEFITS[benefit](l)
    return benefit .. ": " .. text
end

local function addLine(tt, benefit)
    if tt.emberloreDone then return end
    tt.emberloreDone = true
    tt:AddLine(line(benefit), 0.1, 1, 0.1, true)
end

local debug, lastDebug = false, nil

local function forName(name)
    if type(name) ~= "string" or issecret(name) then return nil end
    local key = name:lower()
    local b = byName[key]
    if b and generic[key] and not (nearCamp or not (IsResting and IsResting())) then return nil end
    return b
end

local T = Enum and Enum.TooltipDataType or {}

local function onTooltip(tt, data)
    if not data or (tt.IsForbidden and tt:IsForbidden()) then return end
    local id = data.id
    if issecret(id) then id = nil end
    local first = data.lines and data.lines[1]
    local name = first and first.leftText
    if issecret(name) then name = nil end
    if debug and (id or name) ~= lastDebug then
        lastDebug = id or name
        print(("Emberlore: %s (type %s, id %s)"):format(tostring(name), tostring(data.type), tostring(id)))
    end
    local benefit
    if data.type == T.Item then
        benefit = (id and byItem[id]) or forName(name)
    elseif data.type ~= T.Spell then
        benefit = forName(name)
    end
    if benefit then addLine(tt, benefit) end
end

-- Read the exact wording of each benefit from your own Camp Benefits buff
local function readCampBuff()
    if not (C_UnitAuras and C_UnitAuras.GetAuraDataByIndex) then return end
    if InCombatLockdown and InCombatLockdown() then return end
    nearCamp = false
    for i = 1, 40 do
        local aura = C_UnitAuras.GetAuraDataByIndex("player", i, "HELPFUL")
        if not aura then break end
        local n = aura.name
        if type(n) == "string" and not issecret(n) and n:find("Camp") then
            nearCamp = true
            if n == "Camp Benefits" and C_TooltipInfo and C_TooltipInfo.GetUnitBuffByAuraInstanceID then
                local info = C_TooltipInfo.GetUnitBuffByAuraInstanceID("player", aura.auraInstanceID)
                for _, ln in ipairs(info and info.lines or {}) do
                    local txt = ln.leftText
                    if type(txt) == "string" and not issecret(txt) then
                        local b, rest = txt:match("^(.-):%s*(.+)$")
                        if b and BENEFITS[b] then
                            learned[b] = { text = rest, level = level() }
                        end
                    end
                end
                EmberloreDB.learned = learned
            end
        end
    end
end

local f = CreateFrame("Frame")
f:RegisterEvent("ADDON_LOADED")
f:RegisterEvent("PLAYER_ENTERING_WORLD")
pcall(f.RegisterUnitEvent, f, "UNIT_AURA", "player")
f:SetScript("OnEvent", function(_, event, arg)
    if event == "ADDON_LOADED" then
        if arg == "Emberlore" then
            EmberloreDB = EmberloreDB or {}
            learned = EmberloreDB.learned or {}
        end
        return
    end
    pcall(readCampBuff)
end)

if TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall then
    local function handler(tt, data) pcall(onTooltip, tt, data) end
    if TooltipDataProcessor.AllTypes then
        TooltipDataProcessor.AddTooltipPostCall(TooltipDataProcessor.AllTypes, handler)
    else
        for _, k in ipairs({ "Item", "Object", "Unit" }) do
            if T[k] then TooltipDataProcessor.AddTooltipPostCall(T[k], handler) end
        end
    end
end

-- World objects (like the placed Chair) may not go through the tooltip data processor
if GameTooltip then
    GameTooltip:HookScript("OnTooltipCleared", function(tt) tt.emberloreDone = nil end)
    GameTooltip:HookScript("OnShow", function(tt)
        if tt.emberloreDone then return end
        pcall(function()
            local fs = _G.GameTooltipTextLeft1
            local name = fs and fs:GetText()
            local benefit = forName(name)
            if debug and name ~= lastDebug and type(name) == "string" and not issecret(name) then
                lastDebug = name
                print(("Emberlore: %s (shown)"):format(name))
            end
            if benefit then
                addLine(tt, benefit)
                tt:Show()
            end
        end)
    end)
end

SLASH_EMBERLORE1 = "/emberlore"
SlashCmdList.EMBERLORE = function()
    debug, lastDebug = not debug, nil
    print("Emberlore: debug " .. (debug and "on (hover things to print their names and IDs)" or "off"))
end
