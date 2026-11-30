


local lwl = mods.lightweight_lua
local lwui = mods.lightweight_user_interface



local function NOOP() end

local function visTrue()
    return true
end

local choices = {1, 2, 3}

--For testing, make a small console
--[[
New contract (opens contract window)
Clear contracts --just restart?
Eh for now make like a toggle button for bringing up/dismissing the UI.  1230 130

they want the windows floating.  I can print text here her-style, I need to get that enabled in lwui.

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


local MAIN_X = TEXT_MAIN_X
local MAIN_Y = TEXT_MAIN_Y + TEXT_MAIN_HEIGHT + 5
local MAIN_WIDTH = TEXT_MAIN_WIDTH
local MAIN_HEIGHT = 555

local DEFAULT_PADDING = 5
local HEADER_WIDTH = TEXT_MAIN_WIDTH - 50
local HEADER_HEIGHT = 50

local CHOICE_CONTAINER_WIDTH = 300
local CHOICE_CONTAINER_HEIGHT = 300

local CHOICE_WIDTH = CHOICE_CONTAINER_WIDTH - 20
local CHOICE_HEIGHT = (CHOICE_CONTAINER_HEIGHT / 3) - 20

local CONTRACT_OFFSET_X = CHOICE_CONTAINER_WIDTH + DEFAULT_PADDING + 30
local CONTRACT_OFFSET_Y = TEXT_MAIN_HEIGHT + (FRAME_PADDING * 3)
local CONTRACT_WIDTH = 500
local CONTRACT_HEIGHT = CHOICE_CONTAINER_HEIGHT

local EXTRA_TEXT_HEIGHT = 150
local EXTRA_TEXT_WIDTH = 400

--todo add helper functions to get the bottoms and edges of objects so I don't have to do this silly offset stuff.
--This should make the code much cleaner, if it doesn't I did it wrong.


local dialogRect = lwui.buildContainer(TEXT_MAIN_X, TEXT_MAIN_Y, TEXT_MAIN_WIDTH, TEXT_MAIN_HEIGHT, visTrue, lwui.solidRectRenderFunction(Graphics.GL_Color(.0, .131, .292, .6)), {}, false, false)
local herFrame = lwui.buildContainer(5, 5, HER_FRAME_SIZE, HER_FRAME_SIZE, visTrue, lwui.solidRectRenderFunction(Graphics.GL_Color(.024, .131, .0, .6)), {}, false, false)
local herImage = lwui.buildObject(FRAME_PADDING, FRAME_PADDING, HER_IMAGE_SIZE, HER_IMAGE_SIZE, visTrue, lwui.solidRectRenderFunction(Graphics.GL_Color(.024, .0, .292, .6)))
dialogRect.addObject(herFrame)
herFrame.addObject(herImage)

local mainRect = lwui.buildContainer(dialogRect.left(), dialogRect.bottom() + DEFAULT_PADDING, dialogRect.width, MAIN_HEIGHT, visTrue, lwui.solidRectRenderFunction(Graphics.GL_Color(0, .131, .292, .6)), {}, false, false)
local headerText = lwui.buildFixedTextBox(DEFAULT_PADDING, DEFAULT_PADDING, mainRect.width - DEFAULT_PADDING, HEADER_HEIGHT, visTrue, lwui.solidRectRenderFunction(Graphics.GL_Color(.014, 0, .292, .6)), 20) --todo actually sort the fonts by size, make a font util that
headerText.setText("example text")
mainRect.addObject(headerText)
--gets you font by size and property.  So like, I want the pixel font that is at most this height, and it will tell you, here is the number, here's the height, here's what else about it.
local choiceContainer = lwui.buildVerticalContainer(headerText.left() + DEFAULT_PADDING, headerText.bottom() + DEFAULT_PADDING, CHOICE_CONTAINER_WIDTH, CHOICE_CONTAINER_HEIGHT, visTrue, lwui.solidRectRenderFunction(Graphics.GL_Color(.4, .0, .0, .6)), {}, false, false, 20)
for _,thing in ipairs(choices) do
    print("thing", thing)
    local choiceObject = lwui.buildObject(0, 0, CHOICE_WIDTH, CHOICE_HEIGHT, visTrue, lwui.solidRectRenderFunction(Graphics.GL_Color(.2, .9, .3, .6)))
    choiceContainer.addObject(choiceObject)
end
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
--todo draw a line under the name field box, date
--light blue glow for signature area, signature here in small text, it can be a text box.  Then I make another button? on top of it that captures inputs.

lwui.addTopLevelObject(dialogRect, "MOUSE_CONTROL_PRE")
lwui.addTopLevelObject(mainRect, "MOUSE_CONTROL_PRE")



















