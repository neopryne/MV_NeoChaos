local lwl = mods.lightweight_lua
local lwui = mods.lightweight_user_interface
local nc = mods.neo_chaos


nc.Bindings  = {}
local Bindings = nc.Bindings
local Boons = nc.Boons

local function NOOP() end
Bindings.ALL_BINDINGS = {}
Bindings.AvailableBindings = {}
local AvailableBindings = Bindings.AvailableBindings
local WEAPON_TYPES = lwl.WEAPON_TYPES
--local mInitialized = false

local OBLIGATION_NAME = "NC_CONTRACT_OBLIGATIONS"
--On normal or below, it will roll you three boons of different value.
--On hard or above, it rolls randomly.

--The GF for these will take a weapon type and return a function for that type.
local TYPED_OBLIGATIONS = {{applicableTypes={"ALL"}, generatingFunction=NOOP},"DISALLOW (exclusive with all others)", "charge reduced", "accuracy reduced (invalid for beams)", "spread increased (invalid for beams unless lua)",
    "missile consumption increased", "fuel cost increased", ""}



--
local OBLIGATION_UNTYPED = {{name="Mandate of Madness", description="All crew on your ship are inflicted with the madness debuff (cannot use abilities).",
     augment="NC_BANE_MADNESS", difficulty=3, lua=NOOP}}
    --[[ More impactful ones are rarer.
    fuel consumption up  9
    drones for fuel 15 also lua hard
    shield charge rate down 25% (addative) 4
    shield charge rate down 50% (addative) 8
    shield charge rate down 75% (addative) 12
    Evasion down 5% 3
    Evasion down 10% 5
    Evasion down 15% 7
    Crew take 15% more damage from all sources 3
    Crew take 75% more damage from all sources 24
    Fleet doubled for one jump every sector 5 --This is lua
        two 10
        three 20
    Leave out difficulty for now, and add that later.

    Typed obligations will be generated from a list, with copied created for each applicable weapon type.
    This should also never give you a binding that prevents you from using one of your starting weapon types, as this means you just won't take those.

    ]]

for _,boon in ipairs(OBLIGATION_UNTYPED) do
    Bindings.ALL_BINDINGS[#Bindings.ALL_BINDINGS + 1] = boon
end
--Copy to available list.
for _,boon in ipairs(Bindings.ALL_BINDINGS) do
    AvailableBindings[#AvailableBindings + 1] = boon
end

local function removeIncompatibleBindings(bindingList, boon)
    --get boon type
    --remove bane antitypes
    return bindingList
end

--Pick from availabe bindings, this method is unique to bindings as boons are chosen first in the randomization.
function Bindings.getBinding(boon)
    local possibleBindings = removeIncompatibleBindings(AvailableBindings, boon)
    return possibleBindings[math.random(1,#possibleBindings)]
end

function Bindings.updateAvailableBindings(boon)
    AvailableBindings = removeIncompatibleBindings(AvailableBindings, boon)
end


function Bindings.onSign(binding)
    if binding.onSign then
        binding.onSign()
    end
    if binding.augment then
        Hyperspace.ships(0):AddAugmentation(binding.augment)
    end

    Bindings.loadBinding(binding._index)
end


--boons are saved by their index in ALL_BOONS.
function Bindings.loadBinding(index)
    local definition = Bindings.getBindingDefinition(index)
    Boons.updateAvailableBoons(definition)
    --TODO remove self from own list.
    if definition.lua then
        definition.lua()
    end
end

--then load bindings, like you do.
--todo add persistance
--Saved in player vars under NC_OBLIGATION_[N], where N is index.  0 is disabled, 1 is enabled.  I don't need my structs.