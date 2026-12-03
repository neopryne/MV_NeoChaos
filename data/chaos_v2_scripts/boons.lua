local lwl = mods.lightweight_lua
local lwui = mods.lightweight_user_interface
local nc = mods.neo_chaos

nc.boons  = {}
local boons = nc.boons
local function NOOP() end
nc.AllBoons = {} --add all --self-indexing list?
nc.AvailableBoons = {}
local AvailableBoons = nc.AvailableBoons
--Some boons you can get multiple times, others you can't.  Try Make all augments stackable.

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
    Mind control immunity 16
    stun resist
        50% addative: 2
    suffocation immunity 8
    fire immunity 6

    ]]

--If there's an augment, give it on sign.
local BOON_AMMO_REUSE = {lua=registerAssholeCode, description="Immersive education. :)", power=9}

nc.UNTYPED_BOONS = {NAME_A55H0L3, NAME_ASSHOLE, NAME_NAI, NAME_TYRDEO, NAME_GNOME}
nc.ALL_BOONS = {}



function boons.getBoon()

end

function boons.getBoonDefinition(index)
    return nc.ALL_BOONS[index]
end

local function removeIncompatibleBoons(bindingList, boon)
    --get boon type
    --remove bane antitypes
end


function boons.updateAvailableBoons(binding)
    AvailableBoons = removeIncompatibleBoons(AvailableBoons, binding)
end

--Called once per run, when you sign your name on the initial contract.
--Contract proper calls the onSign for this, and onLoad.  This class only calls onLoads (lua) when actually loading.

--boons are saved by their index in ALL_BOONS.
function boons.loadBoon(index)
    local definition = boons.getBoonDefinition(index)
    nc.bindings.updateAvailableBindings(definition)
    if definition.lua then
        definition.lua()
    end
end