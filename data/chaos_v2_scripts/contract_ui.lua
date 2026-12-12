


local lwl = mods.lightweight_lua
local lwui = mods.lightweight_user_interface
local nc = mods.neo_chaos
local color = lwl.colors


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

1. It is impossible for a mind to be sure that it knows anything.  2. Therefore, anthropically, the universe is a hypothetical.  3. Fictivity is a spectrum.  4. From this comes all else.  Minds arise in local areas of murdaphysics where it is likely for them to have done so.  Some of these minds can comprehend what a mind is and means.  Minds that understand this deeply can change their local murdaphysics.  This is the essence of magic.  Sorcerers are powerful because they say so.  Wizards are powerful because they understand deeply.  A sufficiently powerful wizard is also a sorcerer.  You don't need to solve entropy if you can create energy.  This involves changing the laws of nature, or more likely shifting your perspectives of the world to include more of its infinite self.  From this we can continue to "generate" energy, at least from our reference frame.  

All literals contained in this contract are joint and severable.  I retain express permission to sever your joints.  In the event that any portion of this contract makes it invalid in a given interpretation, that portion shall be removed and reevaluated.  In the event this resolves to the halting problem, the contract is assumed to be enforcable.

Void where prohibited.  Prohibited in the Void.  She is always watching you, forever. :D]]



local SCREEN_WIDTH = 1280
local SCREEN_HEIGHT = 720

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

nc.sHerMood = 100 --todo user var setup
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

--Some things are mood based, some are not.
local function getHerExpression(herMood)
    if herMood > 105 then
        return nc.HER_POG
    elseif herMood > 96 then
        return nc.HER_HAPPY
    elseif herMood > 90 then
        return nc.HER_EH
    elseif herMood > 85 then
        return nc.HER_MIFFED
    elseif herMood > 80 then
        return nc.HER_SAD
    else --<=80
        return nc.HER_ANGRY
    end
end

local herFaceRenderFunction = lwui.dynamicSpriteRenderFunction(herFacePaths, function ()
    return getHerExpression(nc.sHerMood)
end)

local KEY_NAME_SIGNED = "nc_name_signed"
local KEY_PRINTED_NAME = "nc_printed_name"

--Grammar: S of the (AN or N of Ns)
local SUBJECT = {"Gift", "Measure", "Emmination"}
local ADJECTIVES = {"Closed", "Ardent", "Warping"}
local NOUNS = {"Fist", "Loop", "Sun", "Lens", "Eye", "Mind", "Path"}



local mShowContract = false
local mContractObjectClicked = false
local mSelectedOption

local mVignette
local mDialogContainer
local mHerFrame
local mHerImage
local mHerSpeechBox
--Main box
local mMainContainer
local mHeaderTextBox
local mChoiceContainer
local mSelectedChoiceHighlight
local mContractTextBox
local mBelowTextBox
local mPrintNameTextField
local mSignButton

local function NOOP() end

local function contractVis()
    return mShowContract
end

local function visTrue()
    return true
end

local function generateName()
    return lwl.getRandomValue(SUBJECT).." of the "..lwl.getRandomValue(ADJECTIVES).." "..lwl.getRandomValue(NOUNS)
end

--player variable for signed name/what it is.
local function onSign(name, contract)
    mShowContract = false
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

--[[
"Hello renegade :)  <3 <3 <3 <3  What do you say we skip the boring parts and get right down to business?"
]]
local function constructUI()
    --#region UI Definition
    mVignette = lwui.buildObject(0, 0, 1280, 720, contractVis, lwui.solidRectRenderFunction(Graphics.GL_Color(.0, .0, .0, .5)))
    mVignette.setOnClick(NOOP)
    lwui.addTopLevelObject(mVignette, "MOUSE_CONTROL_PRE")
    mDialogContainer = lwui.buildContainer(TEXT_MAIN_X, TEXT_MAIN_Y, TEXT_MAIN_WIDTH, TEXT_MAIN_HEIGHT, contractVis, lwui.solidRectRenderFunction(color.BLACK), {}, false, false)
    mHerFrame = lwui.buildContainer(FRAME_PADDING, FRAME_PADDING, HER_FRAME_SIZE, HER_FRAME_SIZE, contractVis, lwui.solidRectRenderFunction(color.WHITE), {}, false, false)
    mHerImage = lwui.buildObject(FRAME_PADDING, FRAME_PADDING, HER_IMAGE_SIZE, HER_IMAGE_SIZE, contractVis, herFaceRenderFunction)
    mHerSpeechBox = lwui.buildFixedTextBox(HER_FRAME_SIZE + (FRAME_PADDING * 2), FRAME_PADDING, TEXT_MAIN_WIDTH - HER_FRAME_SIZE - (FRAME_PADDING * 2), HER_FRAME_SIZE + 5, contractVis, NOOP, 12)
    mHerSpeechBox.buffer:setTypewriterMode(1)
    mHerSpeechBox.setText("Hello renegade :)  It's so nice to see you again. I've put together a little something for you.")
    mDialogContainer.addObject(mHerFrame)
    mHerFrame.addObject(mHerImage)
    mDialogContainer.addObject(mHerSpeechBox)

    mMainContainer = lwui.buildContainer(mDialogContainer.left(), mDialogContainer.bottom() + DEFAULT_PADDING, mDialogContainer.width, MAIN_HEIGHT, contractVis, lwui.solidRectRenderFunction(color.BLACK), {}, false, false)
    mHeaderTextBox = lwui.buildFixedTextBox(DEFAULT_PADDING, DEFAULT_PADDING, mMainContainer.width - DEFAULT_PADDING, HEADER_HEIGHT, contractVis, lwui.solidRectRenderFunction(Graphics.GL_Color(.014, 0, .292, .6)), 20)
    mHeaderTextBox.setText("Pick one pair of modifiers to apply for the duration of your run.  Choose wisely, this cannot be changed later.")
    mMainContainer.addObject(mHeaderTextBox)
    local selectPadding = 3
    --gets you font by size and property.  So like, I want the pixel font that is at most this height, and it will tell you, here is the number, here's the height, here's what else about it.
    mSelectedChoiceHighlight = lwui.buildObject(-1000, -1000, CHOICE_CONTAINER_WIDTH + (selectPadding * 2), CHOICE_HEIGHT + (selectPadding * 2), visTrue, lwui.solidRectRenderFunction(lwl.colors.WHITE))
    mMainContainer.addObject(mSelectedChoiceHighlight)
    mChoiceContainer = lwui.buildVerticalContainer(mHeaderTextBox.left(), mHeaderTextBox.bottom() + DEFAULT_PADDING, CHOICE_CONTAINER_WIDTH, CHOICE_CONTAINER_HEIGHT, contractVis, NOOP, {}, false, false, 5)
    for _=1,3 do
        local DETAIL_WIDTH = CHOICE_CONTAINER_WIDTH
        --local padding = lwui.buildObject(0, 0, FRAME_PADDING, FRAME_PADDING, visTrue, NOOP) --todo UCO tweak if using.
        local titleText = lwui.buildFixedTextBox(0, 0, DETAIL_WIDTH, 22, contractVis, NOOP, 12)
        local boonText = lwui.buildFixedTextBox(0, 0, DETAIL_WIDTH, 40, contractVis, NOOP, 10)
        local bindingText = lwui.buildFixedTextBox(0, 0, DETAIL_WIDTH, 40, contractVis, NOOP, 10)
        local choiceObject = lwui.buildVerticalContainer(0, 0, CHOICE_WIDTH, CHOICE_HEIGHT, contractVis, lwui.inventoryButtonDefault, {titleText, boonText, bindingText}, false, false, 0)
        mChoiceContainer.addObject(choiceObject)
        choiceObject.setOnClick(function ()
            mSelectedOption = choiceObject
            mSelectedChoiceHighlight.y = mChoiceContainer.y + choiceObject.y - selectPadding
            mSelectedChoiceHighlight.x = mChoiceContainer.x - selectPadding
            --I can make some kind of "highlight object" that I teleport behind the selected option.
            print("Clicked option", _)
        end)
        boonText.textColor = lwl.colors.CYAN
        bindingText.textColor = lwl.colors.RED
    end
    mMainContainer.addObject(mChoiceContainer)
    local scrollContainedWidth = CONTRACT_WIDTH - 20
    mContractTextBox = lwui.buildDynamicHeightTextBox(0, 0, scrollContainedWidth, CONTRACT_HEIGHT, contractVis, NOOP, 8)
    mContractTextBox.setText(LEGAL_IPSUM)
    mContractTextBox.textColor = lwl.colors.BLACK
    local contractContainer = lwui.buildVerticalContainer(0, 0, CONTRACT_WIDTH, CONTRACT_HEIGHT, contractVis, lwui.solidRectRenderFunction(Graphics.GL_Color(95/100, 87/100, 70/100, 1)), {mContractTextBox}, false, true, 0)
    local contractScrollWindow = lwui.buildVerticalScrollContainer(mChoiceContainer.right() + 35, mChoiceContainer.top(), CONTRACT_WIDTH, CONTRACT_HEIGHT, contractVis, contractContainer, lwui.defaultScrollBarSkin)

    mMainContainer.addObject(contractScrollWindow) --todo scroll bar, LEGAL_IPSUM

    -- todo put this under everything else, using offsets.
    mBelowTextBox = lwui.buildFixedTextBox(DEFAULT_PADDING, contractScrollWindow.bottom() + DEFAULT_PADDING, EXTRA_TEXT_WIDTH, EXTRA_TEXT_HEIGHT, contractVis, lwui.solidRectRenderFunction(Graphics.GL_Color(.014, 0, .292, .6)), 20)
    mMainContainer.addObject(mBelowTextBox)
    mBelowTextBox.setText("post contract")
    mBelowTextBox.printFunction = lwl.print_fancy_her_AutoNewlines

    local printNameTitle = lwui.buildFixedTextBox(DEFAULT_PADDING, mBelowTextBox.bottom() + DEFAULT_PADDING, 100, 25, contractVis, lwui.solidRectRenderFunction(Graphics.GL_Color(.014, 0, .292, .6)), 12)
    mMainContainer.addObject(printNameTitle)
    printNameTitle.setText("Print Name:")
    mPrintNameTextField = lwui.buildFixedTextBox(printNameTitle.right() + DEFAULT_PADDING, printNameTitle.top(), 200, 25, contractVis, lwui.solidRectRenderFunction(Graphics.GL_Color(.014, 0, .292, .6)), 12)
    mMainContainer.addObject(mPrintNameTextField)
    mPrintNameTextField.setText("")
    mPrintNameTextField.enableEditing()
    local signatureTitle = lwui.buildFixedTextBox(mPrintNameTextField.right() + DEFAULT_PADDING, printNameTitle.top(), 100, 25, contractVis, lwui.solidRectRenderFunction(Graphics.GL_Color(.014, 0, .292, .6)), 12)
    mMainContainer.addObject(signatureTitle)
    signatureTitle.setText("Signature:")
    signatureTitle.printFunction = lwl.print_fancy_her_AutoNewlines

    mBelowTextBox.width = signatureTitle.rightAbsolute() - printNameTitle.leftAbsolute()

    mSignButton = lwui.buildFixedTextBox(640, printNameTitle.top() - 12, 160, 35, contractVis, lwui.solidRectRenderFunction(Graphics.GL_Color(.1, .1, .1, 1)), 14)
    mSignButton.setText("     Assent")
    mSignButton.printFunction = lwl.print_fancy_her_AutoNewlines
    mSignButton.setOnRelease(function(self, x1, y1)
        --todo ensure name signed first.
        if not mSelectedOption then
            mHerSpeechBox.setText("Let's not get ahead of ourselves.  You still haven't picked your rewards yet!")
            return
        end
        local printedName = mPrintNameTextField.getText()
        if printedName == nil or printedName == "" then
            nc.sHerMood = nc.sHerMood - .7
            mHerSpeechBox.setText("Don't forget to sign your name!")
            return
        end
        onSign(mPrintNameTextField:getText(), mSelectedOption.contract)
    end)
    mMainContainer.addObject(mSignButton)
end
constructUI()

--todo draw a line under the name field box, date
--light blue glow for signature area, signature here in small text, it can be a text box.  Then I make another button? on top of it that captures inputs.
--Outline choice box in blue when hovered, simple render function.
--todo composite render function, which takes other RFs as args and applies all of them inside itself.  Good for things with a background and an outline.

lwui.addTopLevelObject(mDialogContainer, "MOUSE_CONTROL_PRE")
lwui.addTopLevelObject(mMainContainer, "MOUSE_CONTROL_PRE")
--#endregion UI definition


--[[
Choose a valid bane (some names invalidate future banes)
Names are applied after the contract is signed, and only on the first contract.  PV to save.
]]


local function updateChoiceObject(object, contract)
    object.contract = contract
    object.objects[1].setText(contract.name)
    object.objects[2].setText(contract.boon.description)
    object.objects[3].setText(contract.binding.description)
end

local function banStartingWeapons()
    --Get the weapons on the ship, remove their types from the list of banes
end

---Only call when the player ship is set up.
local function generateContract()
    --Get one boon and one binding.  If that one is selected, tell those classes.
    --then make a random name for this contract.
    --First, pick the boon.  Then pick a valid bane that still works with that boon.
    local boon = nc.Boons.getBoon()
    local bane = nc.Bindings.getBinding(boon)
    return {name=generateName(), boon=boon, binding=bane}
end

---Only call when the player ship is set up.  Generates valid contract options.
local function populateOptions()
    for _,choiceObject in ipairs(mChoiceContainer.objects) do
        updateChoiceObject(choiceObject, generateContract())
    end
end

local function prepareContract(herText)
    mHerSpeechBox.setText(herText)
    populateOptions()
end

script.on_internal_event(Defines.InternalEvents.PRE_CREATE_CHOICEBOX, function(locationEvent)
        if not mContractObjectClicked and locationEvent.eventName == "HER_CONTRACT_CLICKED" then
            mShowContract = true
            mContractObjectClicked = true
            banStartingWeapons()
            prepareContract("Hello renegade :)  It's so nice to see you again. I've put together a little something for you.")
            --init the text so that it plays properly, else won't typewriter right
            --todo Maybe do an animation first
            --todo store mcoc in player vars
        end
    end)



--[[
Composition >> inheritance, a lego game
In inheritance, you can only build on things, and things can generally only build on one thing, unless you have multiple inheritance, which is hard.
Composition gives you the benefits without the drawbacks.

]]

















