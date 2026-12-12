local lwl = mods.lightweight_lua
local lwui = mods.lightweight_user_interface
local nc = mods.neo_chaos
local lwsil = mods.lightweight_self_indexing_list

nc.Boons  = {}
local Boons = nc.Boons
local bindings = nc.bindings
local function NOOP() end
Boons.ALL_BOONS = {} --add all --self-indexing list?  nah, just do the indexing myself.  _index = index when I add stuff, because I never remove it from ALL_BOONS, and that's the index that matters.
--The index in other lists doesn't, it's only the global one used for persistance.
Boons.AvailableBoons = {}
local AvailableBoons = Boons.AvailableBoons
--Some boons you can get multiple times, others you can't.  Try Make all augments stackable.

--Any lua here is a generating function to search for the given type of weapon, that takes the index of the WEAPON_TYPE.
--There are no boons with negative numbers.  When I port this to bindings I'll have to do sign extraction.
--I don't think I can do these with augments, actually.
local function generateGeneratingFunction(baseFunction)
    
end


local TYPED_BOON_TEMPLATES = {
    {description="Your %s weapons charge %n% faster.", lua=function(index)
        local type = lwl.WEAPON_TYPES[index]

    end, onSign=function ()
        
    end}
}
local TYPED_BOONS = {}

local function generateTypedBoons()
    for _,template in ipairs(TYPED_BOON_TEMPLATES) do
        for _,weaponType in ipairs(lwl.WEAPON_TYPES) do
            local boon = {description=string.format(template.description, weaponType.friendlyName), types={weaponType.index}}
            if template.lua then
                boon.lua = template.lua(weaponType.index)
            end
            if template.augment then
                boon.augment = string.format(template.augment, weaponType.internalName)
            end
            table.insert(TYPED_BOONS, boon)
        end
    end
end




    --[[ boons typed:
        faster charge
        decreased chain amount
            8s: highly coveted 9 
    ]]
    
    --[[ boons untyped:
    missile reuse chance
    increased chains
    increased chain amount
        1 
        2
        3
    Mind control immunity 16 --mind clouder
    stun resist
        50% addative: 2
    suffocation immunity 8 --some lab upgrade
    fire immunity 6
LOCKED_GLOBAL_TELEPORT
--All of Corby's Boons.
    ]]

--If there's an augment, give it on sign.
--There's an argument to have augs be a table.
local BOON_AMMO_REUSE = {lua=NOOP, description="Your weapons have a 60% chance to not consume missiles. (Stacks multiplicatively with other augments.)", augment="NC_AMMO_REUSE", power=9}

Boons.UNTYPED_BOONS = {BOON_AMMO_REUSE}


for _,boon in ipairs(Boons.UNTYPED_BOONS) do
    Boons.ALL_BOONS[#Boons.ALL_BOONS + 1] = boon
end
--Copy to available list.
for _,boon in ipairs(Boons.ALL_BOONS) do
    AvailableBoons[#AvailableBoons + 1] = boon
end


function Boons.getBoon()
    return AvailableBoons[math.random(1, #AvailableBoons)]
end

local function getBoonDefinition(index)
    return Boons.ALL_BOONS[index]
end

--TODO add when I add types
local function removeIncompatibleBoons(boonList, binding)
    --get bane type
    --remove boon antitypes
    return boonList
end


function Boons.updateAvailableBoons(binding)
    AvailableBoons = removeIncompatibleBoons(AvailableBoons, binding)
end

--Called once per run, when you sign your name on the initial contract.
--Contract proper calls the onSign for this, and onLoad.  This class only calls onLoads (lua) when actually loading.

function Boons.onSign(boon)
    if boon.onSign then
        boon.onSign()
    end
    if boon.augment then
        Hyperspace.ships(0):AddAugmentation(boon.augment)
    end

    Boons.loadBoon(boon._index)
end

--boons are saved by their index in ALL_BOONS.  Maybe pass the boon if easier.
function Boons.loadBoon(index)
    local definition = getBoonDefinition(index)
    bindings.updateAvailableBindings(definition)
    --TODO remove self from own list.
    if definition.lua then
        definition.lua()
    end
end