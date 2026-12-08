


--[[
when loading these, do not run their give_aug code, as that's already been done when they were created this run.
names are case insensitive
ok this is actually super fucked if I want a cursor, so let's not do that.
And not do the rest of putting things you can type into into lwui, they're a serious pain
maybe I can do it later, but prototype first.
I have actually fixed my protos so far here.
Instead grab it from minibuffer

loading this will be annoying-- span multiple files.
]]

local lwl = mods.lightweight_lua

local nc = mods.neo_chaos
nc.Names = {}
local Names = nc.Names

-- --These todo merge these.
-- local OBLIGATION_SPECIAL_NAMED = {{name="Gabe", description="Shield charge rate -100%, 50% ion resist.",
--      augment="NC_NAME_GABE", lua=NOOP},
--     {name="Asshole", description="Y0u c4n'7 3v3n b3 4R53D t0 G37 H15 N4M3 R1GH7??!", lua=NOOP},}


local function NOOP() end




--Augment stuff goes in onSign, as that's persisted externally.

--#region Asshole
local function applyAsshole(locationEvent)
    local heft = .67
    locationEvent.text.data = lwl.trans1337(locationEvent.text.data)

    for choice in vter(locationEvent:GetChoices()) do
        choice.text.data = lwl.trans1337(choice.text.data, heft)
    end
end

function registerAssholeCode()
    lwl.safe_script.on_internal_event("NC_ASSHOLE", Defines.InternalEvents.PRE_CREATE_CHOICEBOX, function(locationEvent)
        applyAsshole(locationEvent)
    end)
end

function deregisterAsshole()
    lwl.safe_script.on_internal_event("NC_ASSHOLE", Defines.InternalEvents.PRE_CREATE_CHOICEBOX, function(locationEvent) end)
end
--#endregion Asshole

--#region Tyrdeo
local function registerTyrdeoCode()
    --Give bird if you don't have one.
    local HARM_COUNT = 20
    local harmCounter = 0
    lwl.safe_script.on_internal_event("NC_TYRDEO", Defines.InternalEvents.ON_TICK, function()
        --If you ever don't have a bird in your crew, you die.
        local foundBird = false
        local crewList = lwl.getAllMemberCrewFromFactory(lwl.filterOwnshipTrueCrew)
        for _,crewmem in ipairs(crewList) do
            --unique_tyrdeo_bird
            if crewmem:GetSpecies() == "unique_tyrdeo_bird" then
                foundBird = true
                return
            end
        end
        if not foundBird then
            harmCounter = harmCounter - 1
            if harmCounter <= 0 then
                harmCounter = HARM_COUNT
                --1 damage
                Hyperspace.ships(0):DamageHull(1, true)
                --maybe play a sound?
            end
        end
    end)
end

local function onSignTyrdeo()
    --give bird
    Hyperspace.ships(0):AddCrewMemberFromString("Tweety", "unique_tyrdeo_bird", false, 0, true, true)
end
--#endregion Tyrdeo

--#region Chompski

local function onSignGnome()
    --give gnome
    Hyperspace.Ship(0):AddCrewMemberFromString("Chompski", "gnome", false, 0, true, false)
end
--#endregion Chompski

--#region Nai

local function registerNaiCode()
    Hyperspace.ships.player.ship.hullIntegrity.second = math.min(15, Hyperspace.ships.player.ship.hullIntegrity.second)
end
--#endregion Nai

--If there's an augment, give it on sign.
local NAME_ASSHOLE = {names={"ass", "asshole"}, lua=registerAssholeCode, message="All this time, and you still can't get his name right?  Maybe this will help...", description="Immersive education. :)"}
--todo a55 code, it doesn't do anything rn.  find how ars+ challenges do it.  Lua, give all enemy 3 stacks if they have <3 stacks.
local NAME_A55H0L3 = {names={"a55", "a55h0l3"}, lua=NOOP, message="Since you're such a big, tough guy, you won't mind if all the other robots are too, right? :)", description="Triple drone boosters on enemy ships."}
local NAME_NAI = {names={"nai", "naimeron"}, lua=registerNaiCode, message="I see.  Then you must desire... to suffer.", description="Max hull set to 15."}
local NAME_TYRDEO = {names={"tyrdeo"}, lua=registerTyrdeoCode, onSign=onSignTyrdeo, message="I can trust you with this then, right?  I know we'd both be utterly devastated if anything were to happen to him.", description="Tyrdeo's bird joins your crew.  If it perishes, so do you."}
local NAME_GNOME = {names={"chompski"}, onSign=onSignGnome, message="Oh, having fond memories of our previous dalliances are we? That can be arranged.", description="It's a little gnome!"}
--lizzard
nc.Names.EMPOWERED_NAMES = {NAME_A55H0L3, NAME_ASSHOLE, NAME_NAI, NAME_TYRDEO, NAME_GNOME}

function Names.getNameDefinition(nameString)
        for _,nameDefinition in ipairs(Names.EMPOWERED_NAMES) do
        for _,name in ipairs(nameDefinition.names) do
            if nameString:lower() == name then
                return nameDefinition
            end
        end
    end
    return nil
end

--Called once per run, when you sign your name on the initial contract.
function Names.onSign(name)
    lwl.persistString("NC_SIGNATURE_NAME", name, false)
    local empowered = Names.getNameDefinition(name)
    if not empowered then return end
    if empowered.onSign then
        empowered.onSign()
    end
    if empowered.augment then
        Hyperspace.ships(0):AddAugmentation(empowered.augment)
    end
    if empowered.lua then
        empowered.lua()
    end
end


function Names.loadName(name)
    --Get the saved name, saved with lwl string save utils.
    local empowered = nc.getNameDefinition(name)
    if not empowered then return end
    if empowered.lua then
        empowered.lua()
    end
end






























-- function nc.applyNameEffects(signatory)
--     --look through all names, else just save this name.  Even that is impressive.
--     for _,nameDefinition in ipairs(mods.neo_chaos.EMPOWERED_NAMES) do
--         for _,name in ipairs(nameDefinition.names) do
--             if signatory:lower() == name then
--                 nameDefinition.lua()
--                 return nameDefinition
--             end
--         end
--     end
--     return {}
-- end