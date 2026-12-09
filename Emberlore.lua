-- Emberlore: shows the buff a WoW: Forever camp item gives, in its tooltip.
-- Values are level 60 values; most of them scale down at lower levels.

local issecret = issecretvalue or function() return false end

-- Tier 1 buff of each profession. Higher-tier items keep it.
local BUFFS = {
    ["Alchemy"]        = { "29 mana every 5 sec", "Blessing of Wisdom", true },
    ["Blacksmithing"]  = { "+34 Strength", "Strength of Earth Totem", true },
    ["Enchanting"]     = { "+13 all stats, +308 armor, +22 all resistances", "Mark of the Wild", true },
    ["First Aid"]      = { "+56 Stamina", "Power Word: Fortitude", true },
    ["Fishing"]        = { "+8% all stats", "Blessing of Kings" },
    ["Herbalism"]      = { "+25 Intellect", "Arcane Intellect", true },
    ["Mining"]         = { "+90 melee attack power", "Blessing of Might", true },
    ["Skinning"]       = { "+2% critical strike chance", "Moonkin Aura / Leader of the Pack" },
    ["Tailoring"]      = { "+32 Spirit", "Divine Spirit", true },
    ["Leatherworking"] = { "Rested XP up to 5% of a level (only if you have none), once per hour" },
}

-- name, profession, tier, use-spell IDs, extra effect, item IDs, generic name
local OBJECTS = {
    { "Mana Well", "Alchemy", 1, { 1230564 } },
    { "Fermenter", "Alchemy", 2, { 1263005 }, "Workstation for some Alchemy recipes" },
    { "Alchemy Laboratory", "Alchemy", 3, { 1263078 }, "Workstation for some Alchemy recipes" },
    { "Sharpening Wheel", "Blacksmithing", 1, { 1230171 } },
    { "Anvil", "Blacksmithing", 2, { 1263041 }, "Anvil for Blacksmithing plans", nil, true },
    { "Master Forge", "Blacksmithing", 3, { 1263073 }, "Workstation for many Blacksmithing plans" },
    { "Enchanted Lute", "Enchanting", 1, { 1230643 } },
    { "Arcane Salvager", "Enchanting", 2, { 1263056 }, "Better disenchanting" },
    { "Arcane Forge", "Enchanting", 3, { 1263082 }, "Workstation for some Enchanting formulas" },
    { "Reagent Bot", "Engineering", 1, { 1230656 }, "No buff: vendor with class reagents and profession supplies" },
    { "Repair Bot", "Engineering", 2, { 1263034 }, "No buff: repairs, reagents and selling for everyone at camp" },
    { "Anarchist's Workbench", "Engineering", 3, { 1263083 }, "No buff: workstation for some Engineering schematics" },
    { "Camp Tent", "Leatherworking", 1, { 1229432 } },
    { "Tanning Rack", "Leatherworking", 2, { 1263031 }, "Workstation for many Leatherworking patterns", nil, true },
    { "Sewing Machine", "Leatherworking", 3, { 1263079 }, "Workstation for many Leatherworking patterns" },
    { "Faction Banner", "Tailoring", 1, { 1229504, 1263425 } },
    { "Spinning Wheel", "Tailoring", 2, { 1263032 }, "Workstation for many Tailoring recipes", nil, true },
    { "Loom", "Tailoring", 3, { 1263080 }, "Workstation for many Tailoring recipes", nil, true },
    { "Incense Candle", "Herbalism", 1, { 1229705 } },
    { "Greenhouse", "Herbalism", 2, { 1262980 }, "Grows herbs from seeds you plant" },
    { "Seed Hybridizer", "Herbalism", 3, { 1263070 }, "Multiplies seeds or turns them into rarer ones" },
    { "Lodestone", "Mining", 1, { 1230161 } },
    { "Rock Garden", "Mining", 2, { 1262975 }, "Slowly spawns a common mining node" },
    { "Molten Foundry", "Mining", 3, { 1263071 }, "Needed for Smelt Heavy Thorium" },
    { "Camp Chair", "Skinning", 1, { 1229517 } },
    { "Field Guide", "Skinning", 2, { 1262985 }, "Read it to learn Track Beasts" },
    { "Trapper's Workbench", "Skinning", 3, { 1262982 }, "Workbench with a trap" },
    { "Cookie's Feast", "Cooking", 2, { 1262978 }, "Stamina food for everyone at camp" },
    { "Iron Oven", "Cooking", 3, { 1263067 }, "Workstation for advanced Cooking recipes" },
    { "First Aid Kit", "First Aid", 1, { 1230117 } },
    { "Toxin Study", "First Aid", 2, { 1262996 }, "Healing potions and anti-venom" },
    { "Plague Doctor's Laboratory", "First Aid", 3, { 1263001 }, "Healing potions and poultices" },
    { "Fish Bowl", "Fishing", 1, { 1229745 } },
    { "Fishing Rack", "Fishing", 2, { 1262990 }, "Uncommon fish nearby for 1 hr, plus lures" },
    { "Fishing Hut", "Fishing", 3, { 1262998 }, "Rare fish nearby for 1 hr, plus lures" },
    { "Basic Campfire Kit", "Cooking", 0, { 818 }, "3 camp item slots", { 279981 } },
    { "Journeyman Campfire Kit", "Cooking", 0, { 1283400 }, "5 camp item slots", { 279961 } },
    { "Expert Campfire Kit", "Cooking", 0, { 1291341 }, "10 camp item slots", { 279974 } },
}

local bySpell, byItem, byName = {}, {}, {}
for _, o in ipairs(OBJECTS) do
    local e = { name = o[1], prof = o[2], tier = o[3], extra = o[5], generic = o[7] }
    for _, id in ipairs(o[4]) do bySpell[id] = e end
    for _, id in ipairs(o[6] or {}) do byItem[id] = e end
    byName[o[1]:lower()] = e
end
byName["basic campfire"] = byName["basic campfire kit"]
byName["journeyman campfire"] = byName["journeyman campfire kit"]
byName["expert campfire"] = byName["expert campfire kit"]

local GOLD, GREEN, GREY = { 1, 0.82, 0 }, { 0.2, 1, 0.2 }, { 0.6, 0.6, 0.6 }

local function addLines(tt, e)
    tt:AddLine(" ")
    if e.tier == 0 then
        tt:AddLine("Campfire: " .. e.extra, GOLD[1], GOLD[2], GOLD[3])
        tt:AddLine("Sit 1 min at it to get every placed camp item's buff (1 hr)", GREY[1], GREY[2], GREY[3], true)
        return
    end
    tt:AddLine(("Camp item: %s, tier %d"):format(e.prof, e.tier), GOLD[1], GOLD[2], GOLD[3])
    local b = BUFFS[e.prof]
    if b then
        tt:AddLine("Buff (1 hr): " .. b[1], GREEN[1], GREEN[2], GREEN[3], true)
        if b[3] then tt:AddLine("Level 60 value, less at lower levels", GREY[1], GREY[2], GREY[3]) end
        if b[2] then tt:AddLine("Doesn't stack with " .. b[2], GREY[1], GREY[2], GREY[3], true) end
    end
    if e.extra then
        tt:AddLine((b and "Also: " or "") .. e.extra, 1, 1, 1, true)
    end
end

local function itemSpellID(itemID)
    local f = (C_Item and C_Item.GetItemSpell) or GetItemSpell
    if not f or not itemID then return nil end
    local ok, _, spellID = pcall(f, itemID)
    if ok and spellID and not issecret(spellID) then return spellID end
end

local debug, lastDebug = false, nil
local T = Enum and Enum.TooltipDataType or {}

local function onTooltip(tt, data)
    if not data or (tt.IsForbidden and tt:IsForbidden()) then return end
    local id = data.id
    if issecret(id) then id = nil end
    local line = data.lines and data.lines[1]
    local name = line and line.leftText
    if issecret(name) or type(name) ~= "string" then name = nil end

    local e
    if data.type == T.Item then
        local spellID = itemSpellID(id)
        if debug and id and id ~= lastDebug then
            lastDebug = id
            print(("Emberlore: %s item %s, use spell %s"):format(name or "?", tostring(id), tostring(spellID)))
        end
        e = (id and byItem[id]) or (spellID and bySpell[spellID]) or (name and byName[name:lower()])
    elseif data.type == T.Spell then
        e = id and bySpell[id]
    elseif name then
        -- World objects and NPCs (placed camp items): skip names shared with town workstations
        local x = byName[name:lower()]
        if x and not x.generic then e = x end
    end
    if e then addLines(tt, e) end
end

if TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall then
    local function handler(tt, data) pcall(onTooltip, tt, data) end
    if TooltipDataProcessor.AllTypes then
        TooltipDataProcessor.AddTooltipPostCall(TooltipDataProcessor.AllTypes, handler)
    else
        for _, k in ipairs({ "Item", "Spell", "Object", "Unit" }) do
            if T[k] then TooltipDataProcessor.AddTooltipPostCall(T[k], handler) end
        end
    end
end

SLASH_EMBERLORE1 = "/emberlore"
SlashCmdList.EMBERLORE = function()
    debug, lastDebug = not debug, nil
    print("Emberlore: debug " .. (debug and "on (hover items to print their IDs)" or "off"))
end
