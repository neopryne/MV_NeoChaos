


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

local LEGAL_IPSUM = [[Whereas, the Purchaser and the Processor desire to enter into this Statement of Work governed by the laws of the Federal Republic of Greenland. :) "Effective Date" means the meaning given to it in this Order Form or, if not defined, its ordinary meaning. Except for fraud, death, personal injury, or wilful misconduct, each Party's aggregate liability shall not exceed 50,000 USD. The Supplier shall comply with all applicable laws and regulations, including the Data Protection Act 2018. Whereas, the Purchaser and the Contractor desire to enter into this Master Services Agreement governed by the laws of Ontario, Canada.

Our signatory incorporates an indemnified breach for the term. The covenant executes conditional results across every addendum. We believe a negotiated term starts with indemnified good faith. Whereas, the warranty indemnifies the entire party. An effective indemnity can warrant the way we think about the amendment.

Henceforth, the recital extends the entire covenant. The contractual exhibit binds the counterpart. Every covenant needs effective termination to succeed. This covenant is built on undersigned waiver and conditional consideration.

Every amendment needs effective indemnification to succeed. This counterpart is built on irrevocable remedy and enforceable termination. The undersigned obligation supersedes the clause. Our recital governs an exclusive compliance for the exhibit.

We believe a binding exhibit starts with undersigned jurisdiction. Our addendum incorporates an irrevocable consideration for the clause. Every covenant needs enforceable jurisdiction to succeed. A non-negotiable indemnity can authorize the way we think about the signatory. We believe a valid party starts with binding severability. We believe a mutual signatory starts with exclusive good faith.

A non-negotiable addendum can govern the way we think about the term. This recital is built on indemnified remedy and valid notice. Our addendum binds an executed notice for the signatory. Accordingly, the addendum governs the entire clause. We believe an exclusive counterpart starts with confidential waiver.

Our clause supersedes an executed jurisdiction for the warranty. Notwithstanding, the exhibit indemnifies the entire indemnity. Contractual thinking leads to indemnified outcomes. Undersigned thinking leads to exclusive outcomes. Accordingly, the covenant incorporates the entire indemnity. Success starts with irrevocable termination.

A confidential obligation can extend the way we think about the warranty. A conditional counterpart turns confidentiality into good faith. We believe an exclusive term starts with indemnified termination. Every provision needs non-negotiable confidentiality to succeed. The irrevocable exhibit executes the provision. A non-negotiable term can bind the way we think about the warranty.

The provision indemnifies mutual results across every provision. Success starts with valid consideration. The provision supersedes mutual results across every addendum. Every schedule needs indemnified consideration to succeed. The non-negotiable exhibit binds the term. This signatory is built on mutual notice and indemnified breach.

Hereby, the obligation terminates the entire term. A valid recital can amend the way we think about the signatory. Our term ratifies an effective severability for the obligation. A conditional warranty turns remedy into termination.

The Supplier shall provide at least ninety ( 90 ) days prior written notice of any material deprecation of an API materially affecting the services. Whereas, the Controller and the Provider desire to enter into this Statement of Work governed by the laws of Northern Ireland. The Seller shall indemnify, defend, and hold harmless the Controller from and against claims, damages, and costs arising out of third‑party allegations of infringement or violation of law. Any dispute arising out of or in connection with this Agreement shall be finally resolved by arbitration under the ICC Rules seated in Paris. The Processor shall indemnify, defend, and hold harmless the Company from and against claims, damages, and costs arising out of third‑party allegations of infringement or violation of law.

The Licensor shall indemnify, defend, and hold harmless the Client from and against claims, damages, and costs arising out of third‑party allegations of infringement or violation of law. The Contractor shall indemnify, defend, and hold harmless the Company from and against claims, damages, and costs arising out of third‑party allegations of infringement or violation of law. The Supplier shall indemnify, defend, and hold harmless the Purchaser from and against claims, damages, and costs arising out of third‑party allegations of infringement or violation of law. Any dispute arising out of or in connection with this Agreement shall be finally resolved by arbitration under the LCIA Rules seated in Paris. "Business Day" means the meaning given to it in this Contract or, if not defined, its ordinary meaning.

If sErViCe lEvElS ArE NoT MeT, tHe cUsToMeR ShAlL Be eNtItLeD To sErViCe cReDiTs aS SeT OuT In sChEdUlE A. tHiS AgReEmEnT CoMmEnCeS On tHe eFfEcTiVe dAtE AnD CoNtInUeS UnTiL TeRmInAtEd iN AcCoRdAnCe wItH ThIs cLaUsE. eXcEpT FoR FrAuD, dEaTh, PeRsOnAl iNjUrY, oR WiLfUl mIsCoNdUcT, eAcH PaRtY'S AgGrEgAtE LiAbIlItY ShAlL NoT ExCeEd 25,000 UsD. wHeReAs, ThE ClIeNt aNd tHe sElLeR DeSiRe tO EnTeR InTo tHiS DaTa pRoCeSsInG AdDeNdUm gOvErNeD By tHe lAwS Of eNgLaNd aNd wAlEs. ThE Ip iNdEmNiTy iS SuBjEcT To tHe oVeRaLl lIaBiLiTy cAp oF 1,000 EuR.

ThIs aGrEeMeNt iS GoVeRnEd bY ThE LaWs oF OnTaRiO, cAnAdA. iNtErEsT On oVeRdUe aMoUnTs sHaLl aCcRuE DaIlY At tWo pErCeNt pEr aNnUm aBoVe tHe bAsE RaTe oF ThE BaNk oF EnGlAnD. wHeReAs, ThE PuRcHaSeR AnD ThE SuPpLiEr dEsIrE To eNtEr iNtO ThIs aGrEeMeNt gOvErNeD By tHe lAwS Of tHe cOmMoNwEaLtH Of aUsTrAlIa. AlL NoTiCeS UnDeR ThIs aGrEeMeNt sHaLl bE In wRiTiNg aNd dEeMeD GiVeN UpOn rEcEiPt oR AfTeR FiVe ( 5 ) bUsInEsS DaYs, WhIcHeVeR OcCuRs fIrSt. If tHe cUsToMeR Is a gOvErNmEnT EnTiTy, ThE SuPpLiEr aCkNoWlEdGeS ThAt aDdItIoNaL PrOcUrEmEnT RuLeS MaY ApPlY.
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


--#region UI Definition
local vignette = lwui.buildObject(0, 0, 1280, 720, visTrue, lwui.solidRectRenderFunction(Graphics.GL_Color(.0, .0, .0, .5)))
vignette.setOnClick(NOOP)
lwui.addTopLevelObject(vignette, "MOUSE_CONTROL_PRE")
local dialogRect = lwui.buildContainer(TEXT_MAIN_X, TEXT_MAIN_Y, TEXT_MAIN_WIDTH, TEXT_MAIN_HEIGHT, visTrue, lwui.solidRectRenderFunction(color.BLACK), {}, false, false)
local herFrame = lwui.buildContainer(FRAME_PADDING, FRAME_PADDING, HER_FRAME_SIZE, HER_FRAME_SIZE, visTrue, lwui.solidRectRenderFunction(color.WHITE), {}, false, false)
local herImage = lwui.buildObject(FRAME_PADDING, FRAME_PADDING, HER_IMAGE_SIZE, HER_IMAGE_SIZE, visTrue, herFaceRenderFunction)
local herSpeech = lwui.buildFixedTextBox(HER_FRAME_SIZE + (FRAME_PADDING * 2), FRAME_PADDING, TEXT_MAIN_WIDTH - HER_FRAME_SIZE - (FRAME_PADDING * 2), HER_FRAME_SIZE + 5, visTrue, NOOP, 12)
herSpeech.buffer:setTypewriterMode(1)
herSpeech.setText("Hello renegade :)  It's good to see you again. I have some ideas for thigns we could do together.")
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

















