--[[

    Boons banning weapons cannot appear with banes buffing them, and once removed, those boons can no longer spawn.
    Some banes can stack.

lots of the weapon-affecting things are going to work like UWM.

Banes will never happen more than once.  Boons can happen repeatedly.


Contract terms have a set of tags
    Associated type
    actually does anything else matter?
    maybe not now but tags are a nice system to have
    perhaps I sort them by type first?  Manually?

All of the augment stuff only runs when you get it, but the lua has to run on load every time.
So if you add player augs with lua, you have to track it in pvs.

Boons are the worst type of judge thing, because they're crew specific, and you're so unlikely to get them.
So I think in the boon draft that you should always get a boon for a crew that's on your ship.





Positive (Only applicable to the player)
"~ type weapons charge +50% faster."
"~ have +100% Accuracy"
"~ pop +1 Shields"
"weapons have halved radius."
"~ have a +50% Chance to dodge defense drone shots."

Negative
"Enemy Crew Gain +100% Sabotage Speed"
"Damaged Systems via Fire/Sabotage deal 2 Hull DMG instead of 1. 
Each System Level Sabotaged deals 1 Hull DMG)" 
"Using cloak will ionize the hacking system." (and vice versa) ok whatever
“Teleporter has +15s Cooldown” uh ok.  be more impactful on cloak or hack.
"Enemy crew will be censored, their sprites will be replaced with silhouettes and their descriptions and health will not be readable." (am not TOO Sure how doable it is but if it is it'd be sick)

Neutral
"Some Enemy crew may be replaced with *any* Non-unique crew type."
"Future sectors will contain additional Chaotic Renegades."
“All Crew Gain +25% DMG Received”
"All crew Suffocation damage is converted into healing."
“All Crew Deal +30% Combat DMG”



All boons
All Bindings

Available boons / bindings
on game load, copy all to available
when you add/load a term, find its incompatibilities and remove them from available
beam = 3, anti-beam = -3.  
typeless things have nil type.  -nil is not a concept.



]]

local userdata_table = mods.multiverse.userdata_table
local vter = mods.multiverse.vter
local get_room_at_location = mods.multiverse.get_room_at_location
local Brightness = mods.brightness
local lwl = mods.lightweight_lua

local function NOOP() end
local WEAPON_TYPES = lwl.WEAPON_TYPES
--Saved in player vars under NC_OBLIGATION_[N], where N is index.  0 is disabled, 1 is enabled.  I don't need my structs.
local OBLIGATION_NAME = "NC_CONTRACT_OBLIGATIONS"
--On normal or below, it will roll you three boons of different value.
--On hard or above, it rolls randomly.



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

local TYPED_OBLIGATIONS = {"DISALLOW (exclusive with all others)", "charge reduced", "accuracy reduced (invalid for beams)", "spread increased (invalid for beams unless lua)",
    "missile consumption increased", "fuel cost increased", ""}
    --[[
    
    ]]


local OLBIGATIONS_BEAM = {}
--
local OBLIGATION_UNTYPED = {{name="Mandate of Madness", description="All crew on your ship are inflicted with the madness debuff (cannot use abilities).",
     augment="NC_BANE_MADNESS", difficulty=3, lua=NOOP},
    }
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
    Fleet doubled for one jump every sector 5
        two 10
        three 20
    ]]

local OBLIGATIONS_ALL = {}

local OBLIGATION_SPECIAL_NAMED = {{name="Gabe", description="Shield charge rate -100%, 50% ion resist.",
     augment="NC_NAME_GABE", lua=NOOP},
    {name="Asshole", description="Y0u c4n'7 3v3n b3 4R53D t0 G37 H15 N4M3 R1GH7??!", lua=NOOP},}

local function applyRestriction()
    --kick all incompatible weapons into inventory, or overflow if no room.  I can't just disable the jump button...  Though I could make the player take damage whenever they jump if they don't clear things.

end

--[[
Choose a valid bane (some names invalidate banes)
]]
local function generateContract()
    
end