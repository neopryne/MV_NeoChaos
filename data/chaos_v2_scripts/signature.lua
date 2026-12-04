




local lwl = mods.lightweight_lua
local lwui = mods.lightweight_user_interface
local lwst = mods.lightweight_stable_time
local nc = mods.neo_chaos

local mLeftMouseClicked = false
local mDrawnPoints = {}
nc.signature = {}
nc.signature.penWidth = 1.5

local function NOOP() end
local visFunc = NOOP


--Render function that renders all points.
--Points fill each tick while clicked (true on tick)

--only for this, doesn't extend well
local function DrawPointsRenderFunction(object)
    --Just draw the points on screen
    for _,point in ipairs(mDrawnPoints) do
        --Render on the screen.
        Graphics.CSurface.GL_DrawCircle(point.x, point.y, nc.signature.penWidth, lwl.colors.RED)
    end
end
--Register said object to the contract UI.

lwst.registerOnTick("nc_signature_drawing", function ()
    if visFunc() then
        if mLeftMouseClicked then
            local mousePos = Hyperspace.Mouse.position
            --If within bounds
                mDrawnPoints[#mDrawnPoints+1] = mousePos
            --end
        end
    end
end, true)

lwl.safe_script.on_internal_event("nc_signature_click", Defines.InternalEvents.ON_MOUSE_L_BUTTON_DOWN, function(x,y)
    mLeftMouseClicked = true
    return Defines.Chain.CONTINUE
end)

lwl.safe_script.on_internal_event("nc_signature_click_up", Defines.InternalEvents.ON_MOUSE_L_BUTTON_UP, function(x,y)
    mLeftMouseClicked = false
    return Defines.Chain.CONTINUE
end)