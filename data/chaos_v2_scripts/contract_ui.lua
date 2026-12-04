


local lwl = mods.lightweight_lua
local lwui = mods.lightweight_user_interface
local nc = mods.neo_chaos
local color = lwl.colors

local function NOOP() end

local mShowContract = true
local function visTrue()
    return mShowContract
end

local choices

--For testing, make a small console
--[[
New contract (opens contract window)
Clear contracts --just restart?
Eh for now make like a toggle button for bringing up/dismissing the UI.  1230 130

they want the windows floating.  I can print text here her-style, I need to get that enabled in lwui.
Using the typewriter feature for dialog.  She writes in HER colored words.
Gonna need an epilepsy warning

I can print sideways, I can make the matrix dropdowns
GL_Rotate(float angle, float x, float y, float z = 1.f)
]]

local TEXT_MAIN_X = 220
local TEXT_MAIN_Y = 10
local TEXT_MAIN_WIDTH = 850
local TEXT_MAIN_HEIGHT = 120
local HER_IMAGE_SIZE = 95
local FRAME_PADDING = 5
local HER_FRAME_SIZE = HER_IMAGE_SIZE + (FRAME_PADDING * 2)

local MAIN_HEIGHT = 555
local DEFAULT_PADDING = 5
local HEADER_HEIGHT = 50
local CHOICE_CONTAINER_WIDTH = 340
local CHOICE_CONTAINER_HEIGHT = 300
local CHOICE_WIDTH = CHOICE_CONTAINER_WIDTH - DEFAULT_PADDING
local CHOICE_HEIGHT = (CHOICE_CONTAINER_HEIGHT / 3) - 20
local CONTRACT_WIDTH = 500
local CONTRACT_HEIGHT = CHOICE_CONTAINER_HEIGHT
local EXTRA_TEXT_HEIGHT = 150
local EXTRA_TEXT_WIDTH = 400

--This should make the code much cleaner, if it doesn't I did it wrong.

nc.HER_HAPPY = 1
nc.HER_EH = 2
nc.HER_POG = 3
nc.HER_SAD = 4
nc.HER_ANGRY = 5
nc.HER_MIFFED = 6
local herFaceFilenames = {"HerHappy", "HerMiffed", "HerD", "HerSad", "HerAngry", "HerMiffedAngry"}
local herFacePaths = {}
for index,filename in ipairs(herFaceFilenames) do
    herFacePaths[index] = "icons/her_expressions/"..filename..".png"
    print(index, herFacePaths[index])
end

nc.sHerMood = nc.HER_HAPPY

local herFaceRenderFunction = lwui.dynamicSpriteRenderFunction(herFacePaths, function ()
    return nc.sHerMood
end)

local KEY_NAME_SIGNED = "nc_name_signed"
local KEY_PRINTED_NAME = "nc_printed_name"

--Grammar: S of the (AN or N of Ns)
local SUBJECT = {"Gift", "Measure", "Emmination"}
local ADJECTIVES = {"Closed", "Ardent", "Warping"}
local NOUNS = {"Fist", "Loop", "Sun"}

local mSelectedContract

local function generateName()
    return lwl.getRandomValue(SUBJECT).." of the "..lwl.getRandomValue(ADJECTIVES).." "..lwl.getRandomValue(NOUNS)
end



--[[
Choose a valid bane (some names invalidate future banes)
Names are applied after the contract is signed, and only on the first contract.  PV to save.
]]
local function generateContract()
    --Get one boon and one binding.  If that one is selected, tell those classes.
    --then make a random name for this contract.
    --First, pick the boon.  Then pick a valid bane that still works with that boon.
    local boon = nc.Boons.getBoon()
    local bane = nc.Bindings.getBinding(boon)
    return {name=generateName(), boon=boon, binding=bane}
end

choices = {generateContract(), generateContract(), generateContract()}

--Regenerate choices after each contract use.

--player variable for signed name/what it is.
local function onSign(name, contract)
    print("Signed contract", name, lwl.dumpObject(contract))
    local previousName = Hyperspace.playerVariables[KEY_NAME_SIGNED]
    if previousName == 0 then
        lwl.persistString(KEY_PRINTED_NAME, name, false)
        nc.Names.onSign(name)
    end

    nc.Boons.onSign(contract.boon)
    nc.Bindings.onSign(contract.binding)
end


local function updateChoiceObject(object, contract)
    object.contract = contract
    object.objects[1].setText(contract.name)
    object.objects[2].setText(contract.boon.description)
    object.objects[3].setText(contract.binding.description)
end


--#region UI Definition
local dialogRect = lwui.buildContainer(TEXT_MAIN_X, TEXT_MAIN_Y, TEXT_MAIN_WIDTH, TEXT_MAIN_HEIGHT, visTrue, lwui.solidRectRenderFunction(color.BLACK), {}, false, false)
local herFrame = lwui.buildContainer(5, 5, HER_FRAME_SIZE, HER_FRAME_SIZE, visTrue, lwui.solidRectRenderFunction(color.WHITE), {}, false, false)
local herImage = lwui.buildObject(FRAME_PADDING, FRAME_PADDING, HER_IMAGE_SIZE, HER_IMAGE_SIZE, visTrue, herFaceRenderFunction)
dialogRect.addObject(herFrame)
herFrame.addObject(herImage)

local mainRect = lwui.buildContainer(dialogRect.left(), dialogRect.bottom() + DEFAULT_PADDING, dialogRect.width, MAIN_HEIGHT, visTrue, lwui.solidRectRenderFunction(color.BLACK), {}, false, false)
local headerText = lwui.buildFixedTextBox(DEFAULT_PADDING, DEFAULT_PADDING, mainRect.width - DEFAULT_PADDING, HEADER_HEIGHT, visTrue, lwui.solidRectRenderFunction(Graphics.GL_Color(.014, 0, .292, .6)), 20) --todo actually sort the fonts by size, make a font util that
headerText.setText("example text")
mainRect.addObject(headerText)
--gets you font by size and property.  So like, I want the pixel font that is at most this height, and it will tell you, here is the number, here's the height, here's what else about it.
local choiceContainer = lwui.buildVerticalContainer(headerText.left(), headerText.bottom() + DEFAULT_PADDING, CHOICE_CONTAINER_WIDTH, CHOICE_CONTAINER_HEIGHT, visTrue, lwui.solidRectRenderFunction(Graphics.GL_Color(.7, .0, .0, .6)), {}, false, false, 20)
for _,contract in ipairs(choices) do
    local DETAIL_WIDTH = 260
    --local padding = lwui.buildObject(0, 0, FRAME_PADDING, FRAME_PADDING, visTrue, NOOP) --todo UCO tweak if using.
    local titleText = lwui.buildFixedTextBox(0, 0, DETAIL_WIDTH, 20, visTrue, lwui.solidRectRenderFunction(Graphics.GL_Color(.014, 0, .292, 1)), 12)
    local boonText = lwui.buildFixedTextBox(0, 0, DETAIL_WIDTH, 38, visTrue, lwui.solidRectRenderFunction(Graphics.GL_Color(.014, .4, .292, 1)), 10)
    local bindingText = lwui.buildFixedTextBox(0, 0, DETAIL_WIDTH, 38, visTrue, lwui.solidRectRenderFunction(Graphics.GL_Color(.014, .7, .292, 1)), 10)
    local choiceObject = lwui.buildVerticalContainer(0, 0, CHOICE_WIDTH, CHOICE_HEIGHT, visTrue, lwui.solidRectRenderFunction(Graphics.GL_Color(.2, .9, .3, .6)), {titleText, boonText, bindingText}, false, false, 2)
    choiceContainer.addObject(choiceObject)
    choiceObject.setOnClick(NOOP)
    boonText.textColor = lwl.colors.CYAN
    bindingText.textColor = lwl.colors.RED
    updateChoiceObject(choiceObject, contract)
end
mainRect.addObject(choiceContainer)
local contractContainer = lwui.buildContainer(choiceContainer.right() + 35, choiceContainer.top(), CONTRACT_WIDTH, CONTRACT_HEIGHT, visTrue, lwui.solidRectRenderFunction(Graphics.GL_Color(0, .4, .1, .4)), {}, false, false)
mainRect.addObject(contractContainer) --todo scroll bar

-- todo put this under everything else, using offsets.
local extraText = lwui.buildFixedTextBox(DEFAULT_PADDING, contractContainer.bottom() + DEFAULT_PADDING, EXTRA_TEXT_WIDTH, EXTRA_TEXT_HEIGHT, visTrue, lwui.solidRectRenderFunction(Graphics.GL_Color(.014, 0, .292, .6)), 20)
mainRect.addObject(extraText)
extraText.setText("post contract")
extraText.printFunction = lwl.print_fancy_her_AutoNewlines

local printNameTitle = lwui.buildFixedTextBox(DEFAULT_PADDING, extraText.bottom() + DEFAULT_PADDING, 100, 25, visTrue, lwui.solidRectRenderFunction(Graphics.GL_Color(.014, 0, .292, .6)), 12)
mainRect.addObject(printNameTitle)
printNameTitle.setText("Print Name:")
local printNameField = lwui.buildFixedTextBox(printNameTitle.right() + DEFAULT_PADDING, printNameTitle.top(), 200, 25, visTrue, lwui.solidRectRenderFunction(Graphics.GL_Color(.014, 0, .292, .6)), 12)
mainRect.addObject(printNameField)
printNameField.setText("")
printNameField.enableEditing()
local signatureTitle = lwui.buildFixedTextBox(printNameField.right() + DEFAULT_PADDING, printNameTitle.top(), 100, 25, visTrue, lwui.solidRectRenderFunction(Graphics.GL_Color(.014, 0, .292, .6)), 12)
mainRect.addObject(signatureTitle)
signatureTitle.setText("Signature:")
signatureTitle.printFunction = lwl.print_fancy_her_AutoNewlines

extraText.width = signatureTitle.rightAbsolute() - printNameTitle.leftAbsolute()

local signButton = lwui.buildFixedTextBox(640, printNameTitle.top() - 12, 160, 35, visTrue, lwui.solidRectRenderFunction(Graphics.GL_Color(.1, .1, .1, 1)), 14)
signButton.setText("     Assent")
signButton.printFunction = lwl.print_fancy_her_AutoNewlines
signButton.setOnRelease(function(self, x1, y1)
    mShowContract = false
    onSign(printNameField:getText(), mSelectedContract)
end)
mainRect.addObject(signButton)

--todo draw a line under the name field box, date
--light blue glow for signature area, signature here in small text, it can be a text box.  Then I make another button? on top of it that captures inputs.
--Outline choice box in blue when hovered, simple render function.
--todo composite render function, which takes other RFs as args and applies all of them inside itself.  Good for things with a background and an outline.

lwui.addTopLevelObject(dialogRect, "MOUSE_CONTROL_PRE")
lwui.addTopLevelObject(mainRect, "MOUSE_CONTROL_PRE")
--#endregion UI definition



local function populateOptions()
    
end





--[[
Composition >> inheritance, a lego game
In inheritance, you can only build on things, and things can generally only build on one thing, unless you have multiple inheritance, which is hard.
Composition gives you the benefits without the drawbacks.

]]

















