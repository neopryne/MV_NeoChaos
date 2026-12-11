--[[
Two lockdown abilities, each with different crystal color and temporal effects.

How does base do unit color?  Is that just flat or can I like...
Can I make them transparent greyscale and put color on top of that?
Yeah ok, I can do it with color and layer 2, and an an empty? base.

A crew where the room they are in is always sped up, while they leave a trail of slowed rooms behind them.  Hell of a boarder.
A crew with two abilities but you have to use one and then the other.  We do this with two different crew types and danny-type code.
]]
local lwl = mods.lightweight_lua
local lwst = mods.lightweight_stable_time
local userdata_table = mods.multiverse.userdata_table

local KEY_LOCKDOWN_SPEEDUP = "FLOCKDOWN"
local KEY_LOCKDOWN_SLOWDOWN = "SLOCKDOWN"
local KEY_POWER_TABLE = "mods.nc.power_table"
local function NOOP() end

local mGlobal = Hyperspace.Global.GetInstance()
local mSoundControl = mGlobal:GetSoundControl()

local flockdown = Hyperspace.CustomLockdownDefinition()
flockdown.color = lwl.colors.RED
flockdown.duration = 6
flockdown.health = 120
flockdown.canDilate = false

local slockdown = Hyperspace.CustomLockdownDefinition()
slockdown.color = lwl.colors.CYAN
slockdown.canDilate = false

local SPEEDUP_FACTOR = 2
local SLOWDOWN_FACTOR = 2

--Also give this charges b/c crystal.
script.on_internal_event(Defines.InternalEvents.ACTIVATE_POWER, function(power, ship)
    local crewmem = power.crew
    local room = lwl.getRoomById(ship.iShipId, crewmem.iRoomId)
    --Persist the room in a userdata_table so we can use it in CANCEL_POWER.
    -- power.table = {}
    local powerTable = userdata_table(crewmem, KEY_POWER_TABLE)
    if power.def.buttonLabel.data == KEY_LOCKDOWN_SPEEDUP then
        powerTable.roomSpeedup = room
        room.extend.timeDilation = room.extend.timeDilation + SPEEDUP_FACTOR
        mSoundControl:PlaySoundMix("temporalFast", 5, false)
        ship.ship:LockdownRoom(crewmem.iRoomId, lwl.pointToPointf(crewmem:GetPosition()), flockdown)
        local effectTimer = flockdown.duration * 20
        lwst.registerOnTick(KEY_LOCKDOWN_SPEEDUP..crewmem.extend.selfId, function ()
            effectTimer = effectTimer - 1
            -- print("effectTimer", effectTimer)
            if effectTimer <= 0 then
                lwst.registerOnTick(KEY_LOCKDOWN_SPEEDUP..crewmem.extend.selfId, nil, false)
                room.extend.timeDilation = room.extend.timeDilation - SPEEDUP_FACTOR
            end
        end, false)
    elseif power.def.buttonLabel.data == KEY_LOCKDOWN_SLOWDOWN then
        room.extend.timeDilation = room.extend.timeDilation - SLOWDOWN_FACTOR
        powerTable.roomSlowdown = room
        mSoundControl:PlaySoundMix("temporalSlow", 5, false)
        ship.ship:LockdownRoom(crewmem.iRoomId, lwl.pointToPointf(crewmem:GetPosition()), slockdown)
        local effectTimer = slockdown.duration * 20
        lwst.registerOnTick(KEY_LOCKDOWN_SLOWDOWN..crewmem.extend.selfId, function ()
            effectTimer = effectTimer - 1
            -- print("effectTimer", effectTimer)
            if effectTimer <= 0 then
                lwst.registerOnTick(KEY_LOCKDOWN_SLOWDOWN..crewmem.extend.selfId, nil, false)
                room.extend.timeDilation = room.extend.timeDilation + SLOWDOWN_FACTOR
            end
        end, false)
    end
end)
