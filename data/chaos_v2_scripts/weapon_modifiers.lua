--UWM-style, but more extensible.
--[[
Boon/banes will call into this class to modify weapons.
When a weapon matches their list they will tell this to add things to it.
Really I'd like UWM to use this class as well.
This class doesn't do persistance, you need to handle that externally.


I need to figure out where I'm handling the addition of weapons

]]
local lwl = mods.lightweight_lua
local lwui = mods.lightweight_user_interface
local nc = mods.neo_chaos
local lwsil = mods.lightweight_self_indexing_list

--if you increase weapon power, you need this. Hyperspace.ships.player.weaponSystem:ForceDecreasePower(99)

--[[
It's up to boons/banes to pass weapons to this.  So I should probably have another class that handles the construction of these things.
This is what applies the boosts from weapon_type_boosts.  Which i should rename to weapon_stat_boosts.
It's actually kind of part 2 to that file, where this does the runtime stuff, and that does the data|info management.
]]

















script.on_internal_event(Defines.InternalEvents_CONSTRUCT_PROJECTILE_FACTORY, function(weapon)
    -- print("Constructing weapon", weapon.blueprint.name)
    -- if not weapon.table then weapon.table = {} end
    weapon.table.modularWeapons = {}
    local weaponTable = weapon.table.modularWeapons
    
    if weapon.iShipId == 0 then
        weaponTable.status = false
        weaponTable.attribute = false
        weaponTable.totalShots = totalShots(weapon)
        weaponTable.shots = 0
        weaponTable.volleys = 0
        weaponTable.origNumShots = weapon.numShots
        weaponTable.blueprintName = weapon.blueprint.name
    end
end)



script.on_internal_event(Defines.InternalEvents.PROJECTILE_FIRE, function(proj, weapon)
    local weaponTable = weapon.table.modularWeapons
    local installed = weaponTable.installed
    for _, fireFunction in pairs(installed) do
        if fireFunction ~= true then
            fireFunction(proj, weapon)
        end
    end
    local shots = weaponTable.shots + 1
    if shots >= weaponTable.totalShots then
        weaponTable.shots = 0
        weaponTable.volleys = math.min(weaponTable.volleys + 1, MAX_BOOST)
    else
        weaponTable.shots = shots
    end
end, -99999)

script.on_internal_event(Defines.InternalEvents.SHIP_LOOP, function(shipMgr)
    local weaponSys = shipMgr.weaponSystem
    if not weaponSys or weaponSys.iHackEffect >= 2 then
        return
    end
    local otherShip = Hyperspace.ships(1 - shipMgr.iShipId)
    local canSlowdownWeapon = not (otherShip and otherShip.ship.bCloaked or shipMgr.bJumping)
    local weapons = weaponSys.weapons
    local size = weapons:size()
    for i = 0, size - 1 do
        local weapon = weapons[i]
        local weaponTable = weapon.table.modularWeapons
        if weapon.powered then
            if canSlowdownWeapon then
                local installed = weaponTable.installed
                if installed.power then
                    slowdownWeapon(weapon, 0.2)
                end
                if installed.adapt then
                    slowdownWeapon(weapon, 0.2)
                end
            end
        else
            weaponTable.shots = 0
            weaponTable.volleys = 0
        end
    end
end, -99999)

---@param shipMgr Hyperspace.ShipManager
local function resetWeapons(shipMgr)
    local weaponSys = shipMgr.weaponSystem
    if not weaponSys or weaponSys.iHackEffect >= 2 then
        return
    end
    local weapons = weaponSys.weapons
    local size = weapons:size()
    for i = 0, size - 1 do
        local weapon = weapons[i]
        local weaponTable = weapon.table.modularWeapons
        weaponTable.shots = 0
        weaponTable.volleys = 0
    end
end

script.on_internal_event(Defines.InternalEvents.JUMP_ARRIVE, resetWeapons, -99999)
script.on_internal_event(Defines.InternalEvents.ON_WAIT, resetWeapons, -99999)

script.on_internal_event(Defines.InternalEvents.WEAPON_COOLDOWN_MOD, function(weapon, mod)
    local weaponTable = weapon.table.modularWeapons
    local installed = weaponTable.installed
    if next(installed) == nil then
        return Defines.Chain.CONTINUE, mod
    end
    if installed.charge then
        mod = mod * 0.5 / math.max(weaponTable.origNumShots, 1)
    end
    if installed.cooldown then
        mod = mod * 0.8
    end
    if installed.chain then
        mod = mod * (1 - 0.15 * weaponTable.volleys)
    end
    return Defines.Chain.CONTINUE, mod
end, -99999)

script.on_internal_event(Defines.InternalEvents.DAMAGE_BEAM, function(shipMgr, _, location, damage, _, beamHit)
    if damage.bLockdown and beamHit == Defines.BeamHit.NEW_ROOM then
        local ship = shipMgr.ship
        local room = ship:GetSelectedRoomId(location.x, location.y, true)
        ship:LockdownRoom(room, location)
    end
    return Defines.Chain.CONTINUE, beamHit
end, -99999)