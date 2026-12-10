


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

local LEGAL_IPSUM = [[By entering into this agreement, you agree to forfeit your rights :)  All obligations must be strictly fufilled in accordance to Her satisfaction in order to be eligible to receive the corresponding benefits (hereafter boons).  In return, the signee shall be granted one (1) of the selections offered herein.  This agreement is nontransferable and nonrefundable.  Existing contracts that would prevent the signage of this agreement are nullified retroactively in absentia.

Lorum ipswitch doorknob zit hamlet.  Consecutor, in the course of human events, it may become necessary for certain alien and inalienable rights to conduct themselves such that your bassist belongs to the United Federation of Argentina.

No part of this agreement shall be construed as lending any credence to claims to the throne of Denmark.  :(){ :|:& };:  Be there or be octangular.  This sentence contains itself.  This one doesn't.  This one is an example of a garden variety pathing glitch.  Nevertheless, without malice aforethought, the ideas construed within this agreement cannot be held liable for any damages that might arise to money or soul.  I am a stange loupe.  Affidavit notwithstanding a blunt force trauma to the drawbridge.

In the event that such conduct is severed, so shall your head.  The industrial revolution and its consequences have been really great for everyone always.  I hereby endorse Lark`itthikakaapellion the seventy sixth, Scourge of the Etterworlds and Grand High Bonewipe of the Sanctimonious Thump as everlasting ruler for life of the Karwep kingdoms.  Your soul is redeemable at eligible vendors for two meal voucher tickets.  No cash value.  Available resources will be consumed at the discretion of the authorizing party to produce value for chairfolders.  No amount of cryptcurrency can remedy this.

lol.  lmao.  <3

###$#$#$#$#$##$#$$$$#$$$#$#$$#$$####  That's the sound a cockatoo makes while moshing.  But where is the mosh pit?  42 Excedrin drive, California.  It lives inside the tiny sauce pans living in your eyes, but good news: they're homeopic.  But where is my home?  Among the clouds, where the great nethering scoundels lie in wait, to rid me of my sacred prize?  No.  It's actually two doors over to your right.  I can appreciate an overture, but with the condition that things are in these days I'm just not sure it's worth it.  Everthing comes and goes but the coming isn't good enough and the going makes me sad... turnalia, where boys run around with tree branches and thwack people with them.

Among the many ways you could fail to conduct yourself in such a way as to keep your end of the bargain include, but are not limited to, 
    Drowning, searching, becoming encased in ice, sucumbing to the schemes of an erstwhile advisor, landmines, artichokes, the funny button, nested counterfactuals, incuring the wrath of an angry orchid, children's conspiracies, nutmeg, nondisclosure agreements incompatible with section 52.b.1, dellah, delialah, praxis, Ayatollahs in Iran, terror in Afghanistan, menace, double strike, islandwalk, islandhome, bands with other, rebound, annuity melding, leiderhosen, Wentworth Heavy Industries, a noteable fraction of the third sector's inhabitents, breaking, entering, particularly into this contract, hobknobbing, brownnosing, providing services solicitied through untoward methods, backtrample, lifetouch, dennis, crombopulate, rebound, netherwarts, inability to comply with any portion of this agreement, failure to recognize one's own mortality, hubris, fear, surprise, efficiency, near fanatical devition to the Grand Priest Lord, cromulance, rebound, 

1. It is impossible for a mind (abstract concept) to be sure that it knows anything.  2. Therefore, anthropically, the universe is a hypothetical.  3. Fictivity is a spectrum.  4. From this comes all else.  Minds arise in local areas of murdaphysics where it is likely for them to have done so.  Some of these minds can comprehend what a mind is and means.  Minds that understand this deeply can change their local murdaphysics.  This is the essence of magic.  Sorcerers are powerful because they say so.  Wizards are powerful because they understand deeply.  A sufficiently powerful wizard is also a sorcerer.  You don't need to solve entropy if you can create energy.  This involves changing the laws of nature, or more likely shifting your perspectives of the world to include more of its infinite self.  From this we can continue to "generate" energy, at least from our reference frame.  

All literals contained in this contract are joint and severable.  I retain the express permission to sever your joints.  In the event that any portion of this contract makes it invalid in a given interpretation, that portion shall be removed and reevaluated.  In the event this resolves to the halting problem, the contract is assumed to be enforcable.

Void where prohibited.  Prohibited in the Void.  She is always watching you, forever. :D]]

--Grimdark expy lines
--[[
I know I am, but what are you?
Also try Forgemaster! (+tweaks)
Unfortunately corporeal!

<mod:findLike type="titleScreen">
      <mod:findLike type="splashImages">
          <mod-append:splashImage x="1050" y="270" center="true" chance="1">name_of_your_splash_image</mod-append:splashImage><!--if you want a normal text splash, leave all attributes but chance as they are, and change the chance as you see fit-->
      </mod:findLike>
</mod:findLike>
Put this in your hyperspace.xml.append
you can have as many mod-append:splashImage things as you want also
and if the name of your splash image is splash_sex.png, you would just put sex as the name_of_your_splash_image
]]

local SCREEN_WIDTH = 1280
local SCREEN_HEIGHT = 720 --690 current bottom

local side_padding = 210
local top_padding = 10
local bottom_padding = 20

local DEFAULT_PADDING = 5
local TEXT_MAIN_X = side_padding
local TEXT_MAIN_Y = top_padding
local TEXT_MAIN_WIDTH = SCREEN_WIDTH - side_padding * 2
local TEXT_MAIN_HEIGHT = 120 --This is a good size for Her image to work with.
local HER_IMAGE_SIZE = 95
local FRAME_PADDING = 5
local HER_FRAME_SIZE = HER_IMAGE_SIZE + (FRAME_PADDING * 2)

local MAIN_HEIGHT = SCREEN_HEIGHT - TEXT_MAIN_HEIGHT - top_padding - bottom_padding - DEFAULT_PADDING--555
local HEADER_HEIGHT = 50
local CHOICE_CONTAINER_WIDTH = 400
local CHOICE_CONTAINER_HEIGHT = 350
local CHOICE_WIDTH = CHOICE_CONTAINER_WIDTH
local CHOICE_HEIGHT = (CHOICE_CONTAINER_HEIGHT / 3) - 10
local MIDDLE_PADDING = 20
local CONTRACT_WIDTH = TEXT_MAIN_WIDTH - CHOICE_CONTAINER_WIDTH - MIDDLE_PADDING - 40
local CONTRACT_HEIGHT = CHOICE_CONTAINER_HEIGHT
local EXTRA_TEXT_HEIGHT = 120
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
local NOUNS = {"Fist", "Loop", "Sun", "Lens", "Eye", "Mind", "Path"}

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
    lwui.mClickedObject = nil
end


local function updateChoiceObject(object, contract)
    object.contract = contract
    object.objects[1].setText(contract.name)
    object.objects[2].setText(contract.boon.description)
    object.objects[3].setText(contract.binding.description)
end

--[[
"Hello renegade :)  <3 <3 <3 <3  What do you say we skip the boring parts and get right down to business?"

]]

--#region UI Definition
local vignette = lwui.buildObject(0, 0, 1280, 720, visTrue, lwui.solidRectRenderFunction(Graphics.GL_Color(.0, .0, .0, .5)))
vignette.setOnClick(NOOP)
lwui.addTopLevelObject(vignette, "MOUSE_CONTROL_PRE")
local dialogRect = lwui.buildContainer(TEXT_MAIN_X, TEXT_MAIN_Y, TEXT_MAIN_WIDTH, TEXT_MAIN_HEIGHT, visTrue, lwui.solidRectRenderFunction(color.BLACK), {}, false, false)
local herFrame = lwui.buildContainer(FRAME_PADDING, FRAME_PADDING, HER_FRAME_SIZE, HER_FRAME_SIZE, visTrue, lwui.solidRectRenderFunction(color.WHITE), {}, false, false)
local herImage = lwui.buildObject(FRAME_PADDING, FRAME_PADDING, HER_IMAGE_SIZE, HER_IMAGE_SIZE, visTrue, herFaceRenderFunction)
local herSpeech = lwui.buildFixedTextBox(HER_FRAME_SIZE + (FRAME_PADDING * 2), FRAME_PADDING, TEXT_MAIN_WIDTH - HER_FRAME_SIZE - (FRAME_PADDING * 2), HER_FRAME_SIZE + 5, visTrue, NOOP, 12)
herSpeech.buffer:setTypewriterMode(1)
herSpeech.setText("Hello renegade :)  It's so nice to see you again. I've put together a little something for you.")
dialogRect.addObject(herFrame)
herFrame.addObject(herImage)
dialogRect.addObject(herSpeech)

local mainRect = lwui.buildContainer(dialogRect.left(), dialogRect.bottom() + DEFAULT_PADDING, dialogRect.width, MAIN_HEIGHT, visTrue, lwui.solidRectRenderFunction(color.BLACK), {}, false, false)
local headerText = lwui.buildFixedTextBox(DEFAULT_PADDING, DEFAULT_PADDING, mainRect.width - DEFAULT_PADDING, HEADER_HEIGHT, visTrue, lwui.solidRectRenderFunction(Graphics.GL_Color(.014, 0, .292, .6)), 20)
headerText.setText("example text")
mainRect.addObject(headerText)
--gets you font by size and property.  So like, I want the pixel font that is at most this height, and it will tell you, here is the number, here's the height, here's what else about it.
local choiceContainer = lwui.buildVerticalContainer(headerText.left(), headerText.bottom() + DEFAULT_PADDING, CHOICE_CONTAINER_WIDTH, CHOICE_CONTAINER_HEIGHT, visTrue, NOOP, {}, false, false, 5)
for _,contract in ipairs(choices) do
    local DETAIL_WIDTH = CHOICE_CONTAINER_WIDTH
    --local padding = lwui.buildObject(0, 0, FRAME_PADDING, FRAME_PADDING, visTrue, NOOP) --todo UCO tweak if using.
    local titleText = lwui.buildFixedTextBox(0, 0, DETAIL_WIDTH, 22, visTrue, NOOP, 12)
    local boonText = lwui.buildFixedTextBox(0, 0, DETAIL_WIDTH, 40, visTrue, NOOP, 10)
    local bindingText = lwui.buildFixedTextBox(0, 0, DETAIL_WIDTH, 40, visTrue, NOOP, 10)
    local choiceObject = lwui.buildVerticalContainer(0, 0, CHOICE_WIDTH, CHOICE_HEIGHT, visTrue, lwui.inventoryButtonDefault, {titleText, boonText, bindingText}, false, false, 0)
    choiceContainer.addObject(choiceObject)
    choiceObject.setOnClick(function ()
        print("Clicked option", _)
    end)
    boonText.textColor = lwl.colors.CYAN
    bindingText.textColor = lwl.colors.RED
    updateChoiceObject(choiceObject, contract)
end
mainRect.addObject(choiceContainer)
local scrollContainedWidth = CONTRACT_WIDTH - 20
local contractText = lwui.buildDynamicHeightTextBox(0, 0, scrollContainedWidth, CONTRACT_HEIGHT, visTrue, NOOP, 8)
contractText.setText(LEGAL_IPSUM)
contractText.textColor = lwl.colors.BLACK
local contractContainer = lwui.buildVerticalContainer(0, 0, CONTRACT_WIDTH, CONTRACT_HEIGHT, visTrue, lwui.solidRectRenderFunction(Graphics.GL_Color(95/100, 87/100, 70/100, 1)), {contractText}, false, true, 0)
local contractScrollWindow = lwui.buildVerticalScrollContainer(choiceContainer.right() + 35, choiceContainer.top(), CONTRACT_WIDTH, CONTRACT_HEIGHT, visTrue, contractContainer, lwui.defaultScrollBarSkin)

mainRect.addObject(contractScrollWindow) --todo scroll bar, LEGAL_IPSUM

-- todo put this under everything else, using offsets.
local extraText = lwui.buildFixedTextBox(DEFAULT_PADDING, contractScrollWindow.bottom() + DEFAULT_PADDING, EXTRA_TEXT_WIDTH, EXTRA_TEXT_HEIGHT, visTrue, lwui.solidRectRenderFunction(Graphics.GL_Color(.014, 0, .292, .6)), 20)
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
    --todo ensure name signed first.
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

















