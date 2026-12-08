--[[
Rounds down for fractional amounts.

This doesn't work for dynmaic applications, like "the weapon in my first weapon slot", or "-power for weapons with >11s cooldown"
This version only checks what things should apply to once.  I guess I could give you an optional argument to enable checking every frame or something.
But it would be much more performance intensive, and should be used sparingly.
Actually the hardest thing about this will be a good UI representation.
It's not like that happens automatically.  Probably need to like, totally rewrite the gun info display.
Maybe make an asterisk when weapons are equipped.

This does not add chain to things without chain.
]]
local lwl = mods.lightweight_lua
local lwui = mods.lightweight_user_interface
local lwsb = mods.lightweight_statboosts
local userdata_table = mods.multiverse.userdata_table
lwl.weapon_boosts = {}
local Boosts = lwl.weapon_boosts
Boosts.STAT_NAMES = {chargeSpeed="chargeSpeed", weaponPower="weaponPower"}

local WEAPON_BOOST_TABLE_NAME = "lwl_weapon_stat_boosts"
--This keeps a list of kinds of weapons it should boost, and passes them to weapon_modifiers.
--There's a good argument this should go in NC and now lwl.

--These are functions that do two things: Check if a gun is one they apply to, and :Apply to that gun.
local mWeaponModifiers = {}


local function playerWeaponsFilterFunction(weapon)
    return weapon.iShipId == 0
end

local function generatePlayerWeaponTypeFilterFunction(weaponType)
    return function (weapon)
        if not userdata_table(weapon, WEAPON_BOOST_TABLE_NAME).weaponType then
            userdata_table(weapon, WEAPON_BOOST_TABLE_NAME).weaponType = lwl.findWeaponType(weapon.blueprint.name)
        end
        return playerWeaponsFilterFunction(weapon) and weaponType == userdata_table(weapon, WEAPON_BOOST_TABLE_NAME).weaponType
    end
end



---Prevents the specified weapon type from charging.
---@param type any one of lwl.WEAPON_TYPES
function Boosts.prohibitWeaponType(type)
    --this is more complicated, do this later.
end

---comment
---@param filterFunction function that takes a weapon and returns true if this boost should apply to it, and false otherwise.
---@param amount number The numeric value of the action to apply to matching weapons.
---@param action string One of lwsb.ACTION_SET, lwsb.ACTION_NUMERIC_ADD, lwsb.ACTION_NUMERIC_MULTIPLY
---@param effect string From lwl.weapon_boosts.STAT_NAMES, the attribute of the weapon to modify.
function Boosts.applyAlteration(filterFunction, amount, action, effect)
    table.insert(mWeaponModifiers, {filterFunction=filterFunction, amount=amount, action=action, effect=effect})
    --todo apply to existing matching weapons now.
end





script.on_internal_event(Defines.InternalEvents_CONSTRUCT_PROJECTILE_FACTORY, function(weapon)
    -- print("Constructing weapon", weapon.blueprint.name)
    local weaponTable = userdata_table(weapon, WEAPON_BOOST_TABLE_NAME)

    --I think I want to have all of the boosts ready to go at fire time.
    --But for which boosts to apply, I should list those here?
    --The thing is, it's so much more extensible to do this at runtime.
    --If I only apply this to weapons currently equipped, it's probably fine?  Like there won't be that many stat boosts, and it's only O(n) then.
    --Like mmmaybe I do it for enemy weapons as well, but those will get filtered out.
    --So, we don't actually do anything here?
    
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

--todo is this time stable?
script.on_internal_event(Defines.InternalEvents.SHIP_LOOP, function(shipMgr)
    local weaponSys = shipMgr.weaponSystem
    --if weapon charge has changed since last tick, adjust it by mult.
    --If weapon charge exceeds .second - addative, or set - addative, then set the weapon to fully charged.
    --I don't think we can change cooldown.second on the fly, but should check in case it works to simplyfy things.
    -- local cooldown = weapon.cooldown
    -- if cooldown.first <= 0 or cooldown.second <= 0 or cooldown.first >= cooldown.second then
    --     return
    -- end
end, -99999)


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