local lwl = mods.lightweight_lua
local lwui = mods.lightweight_user_interface
local nc = mods.neo_chaos


nc.bindings  = {}
local bindings = nc.bindings

local function NOOP() end
nc.AllBindings = {}
nc.AvailableBindings = {}
local AvailableBindings = nc.AvailableBindings
--local mInitialized = false

--Pick from availabe bindings, but also 
function bindings.getBinding(boon)
    local possibleBindings = removeIncompatibleBindings(AvailableBindings, boon)
end

function bindings.updateAvailableBindings(boon)
    AvailableBindings = removeIncompatibleBindings(AvailableBindings, boon)
end

local function removeIncompatibleBindings(bindingList, boon)
    --get boon type
    --remove bane antitypes
end



local function applyRestriction()
    --locked weapons don't change.
    --This is easy with an internal that sets charge speed to 0 for those types.
end


nc.AvailableBindings = lwl.deepCopyTable(nc.AllBindings) --todo how does this work with... I think it doesn't work with functions.
