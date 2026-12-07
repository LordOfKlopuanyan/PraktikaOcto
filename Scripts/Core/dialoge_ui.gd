extends Control

@onready var dialoge_ui: Control = $"."
@onready var main_character_icon: Sprite2D = %MainCharacterIcon
@onready var teammate_icon: Sprite2D = %TeammateIcon
@onready var another_side_icon: Sprite2D = %AnotherSideIcon
@onready var character_name_text: RichTextLabel = %CharName
@onready var dialoge_text: RichTextLabel = %Dialoge
@onready var naming: PanelContainer = %Naming

var stopScript = false
var ctrlSpeed = false
var nextDialoge = false
var currentDialoge = {}
var currentDialogeStep = 0
var currentDialogeOrder = []
var opponentName = ""
var secondName = ""
var imgEdit = main_character_icon

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	dialoge_text.visible_characters = 0
	# ВСЕ НИЖЕ ДЛЯ ТЕСТА
	#Character.selectedCaptain = "Marisha"
	#Character.team = ["MarishaTest", "SophyTest", "ElizaTest"]
	#print(JSONData.storyDialogeData["TestDialoge"])
	#startDialog(
		#{
			#"Main" : "Скажи честно, это вообще [b]пиздец[/b] что ли? Я не могу ничего сделать даже, это ужас... Ладно. Давайте я напишу большой текст чтобы потестиь прогу побольше, хотя я не уверен что она вообще сработает, ибо это пиздец",
			#"Main1" : "Опа, второй диалог работает, ахуеть",
			#"Show" : "Main",
			#"Narrator" : "Мяу мяу я без текста имени",
			#"SetOpponent" : "Роуз",
			#"Show1" : "Opponent",
			#"Opponent" : "Я Роуз, я какаю, я опопнент и имя поставилось значит работает",
			#"Second" : "TestingDialoge",
			#"Captain" : "А я капитанская дура"
		#}
	#)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#Показ текста движущийся + добавить можно скорость скролла
	if dialoge_text.visible_characters < len(dialoge_text.text) and not stopScript:
		var previousLetter = dialoge_text.text[dialoge_text.visible_characters - 1]
		stopScript = true
		if previousLetter == "," or previousLetter == "." or previousLetter == "\n" or previousLetter == "!" or previousLetter == "?":
			if not ctrlSpeed:
				await get_tree().create_timer(Settings.dialogeSpeed * 5 * delta).timeout
				dialoge_text.visible_characters += 1 * max(1, round(len(dialoge_text.text) / 100))
			else:
				dialoge_text.visible_characters += 2 * max(1, round(len(dialoge_text.text) / 100))
		else:
			if not ctrlSpeed:
				await get_tree().create_timer(Settings.dialogeSpeed * 1.2 * delta).timeout
				dialoge_text.visible_characters += 1 * max(1, round(len(dialoge_text.text) / 100))
			else:
				dialoge_text.visible_characters += 2 * max(1, round(len(dialoge_text.text) / 100))
		stopScript = false
		
	if nextDialoge == true:
		if currentDialoge == {}:
			nextDialoge = false
		else:
			if currentDialogeStep < len(currentDialogeOrder):
				nextDialoge = false
				if currentDialogeOrder[currentDialogeStep] == "SetOpponent":
					setOpponent(currentDialoge[currentDialoge.keys()[currentDialogeStep]])
				if currentDialogeOrder[currentDialogeStep] == "Main" or currentDialogeOrder[currentDialogeStep] == "Narrator" or currentDialogeOrder[currentDialogeStep] == "Opponent":
					showText(
						{
							currentDialoge.keys()[currentDialogeStep] : currentDialoge[currentDialoge.keys()[currentDialogeStep]]
						}
					)
				
				if currentDialogeOrder[currentDialogeStep] == "Second":
					if Character.team:
						secondName = Character.team[randi_range(0, len(Character.team) - 1)]
						var secondDialogeOption = JSONData.npcDialogeData["NPC"]["SecondEventPhrases"][currentDialoge[currentDialoge.keys()[currentDialogeStep]]][secondName]
						showText(
							{
								currentDialoge.keys()[currentDialogeStep] : secondDialogeOption
							}
						)
					else:
						nextDialoge = true
					
				if currentDialogeOrder[currentDialogeStep] == "Captain":
					if Character.selectedCaptain != "":
						showText(
							{
								currentDialoge.keys()[currentDialogeStep] : currentDialoge[currentDialoge.keys()[currentDialogeStep]]
							}
						)
					else:
						nextDialoge = true
				if currentDialogeOrder[currentDialogeStep] == "ImageMode":
					if currentDialoge[currentDialoge.keys()[currentDialogeStep]] == "Main":
						imgEdit = main_character_icon
					if currentDialoge[currentDialoge.keys()[currentDialogeStep]] == "Second" or currentDialoge[currentDialoge.keys()[currentDialogeStep]] == "Captain":
						imgEdit = teammate_icon
					if currentDialoge[currentDialoge.keys()[currentDialogeStep]] == "Opponent":
						imgEdit = another_side_icon
					nextDialoge = true
				if currentDialogeOrder[currentDialogeStep] == "Change":
					textureImages(currentDialoge[currentDialoge.keys()[currentDialogeStep]])
				if currentDialogeOrder[currentDialogeStep] == "Hide" or currentDialogeOrder[currentDialogeStep] == "Dark" or currentDialogeOrder[currentDialogeStep] == "Light" or currentDialogeOrder[currentDialogeStep] == "Show":
					var renameForFunctionProperty = currentDialoge[currentDialoge.keys()[currentDialogeStep]]
					if str(renameForFunctionProperty) == "Main":
						renameForFunctionProperty = main_character_icon
					if str(renameForFunctionProperty) == "Second" or str(renameForFunctionProperty) == "Captain":
						renameForFunctionProperty = teammate_icon
					if str(renameForFunctionProperty) == "Opponent":
						renameForFunctionProperty = another_side_icon
					changeImages(renameForFunctionProperty, currentDialoge.keys()[currentDialogeStep])
				currentDialogeStep += 1
			else:
				endDialog()

"""Действия (нумеруются если повторяются)
 "Main" : [text] - главный персонаж
 "Narrator" : [text] - без персонажа
 "Captain" : [text] - капитан (Мариша там, кто-то еще), если капитана нет - скипается
 "Second" : [reactionEvent] - достает диалоги всех второстепенных персонажей, затем отслеживая
 кто в команде, проигрывает один из их диалогов (на особый собственно уникальный пометится)
 "SetOpponent" : [text] - задать персонажу с другой стороны имя
 "Opponent" : [text] - персонаж с другой стороны
 "Hide" : [Main/Second/Opponent/Captain] - скрывает
 "Dark" : [Main/Second/Opponent/Captain] - затемняет - пока что вычеркнуты
 "Light" : [Main/Second/Opponent/Captain] - осветляет - пока что вычеркнуты
 "Show" : [Main/Second/Opponent/Captain] - показывает
 "Change" : [SpriteName] - меняет картинку
 "ImageMode" : [Main/Second/Opponent/Captain] - для кого устанавливать картинки
 Captain и Second одновременно не могут быть на экране?
"""

func shade(who: Sprite2D, negative: bool):
	if not negative:
		#Разные выборы шейдинга, верхний более темный
		#who.self_modulate = Color(0.3, 0.3, 0.3, 0.5)
		who.self_modulate = Color(0.75, 0.75, 0.75, 0.75)
	else:
		who.self_modulate = Color(1, 1, 1, 1)
	

func textureImages(imgName: String):
	imgEdit.texture = load("res://Assets/Sprites/Characters/Story/" + imgName + ".png")
	nextDialoge = true

func changeImages(who: Sprite2D, option: String):
	var options = []
	for i in option:
		if i == "1" or i == "2" or i == "3" or i == "4" or i == "5" or i == "6" or i == "7" or i == "8" or i == "9" or i == "0":
			pass
		else:
			options.append(i)
	options = ''.join(options)
	if (options == "Hide"):
		who.set_visible(false)
	if (options == "Show"):
		who.set_visible(true)
	nextDialoge = true

func setOpponent(name: String):
	opponentName = name
	nextDialoge = true

func startDialog(dialoge: Dictionary):
	currentDialoge = dialoge
	dialoge_ui.set_visible(true)
	dialoge_text.visible_characters = 0
	main_character_icon.texture = load("res://Assets/Sprites/Characters/Story/" + Character.selectedCharacter + ".png")
	for phrase in dialoge:
		var phraseActing = []
		for i in phrase:
			if i == "1" or i == "2" or i == "3" or i == "4" or i == "5" or i == "6" or i == "7" or i == "8" or i == "9" or i == "0":
				pass
			else:
				phraseActing.append(i)
		phraseActing = ''.join(phraseActing)
		currentDialogeOrder.append(phraseActing)
	nextDialoge = true

func showText(input: Dictionary):
	if not Input.is_action_pressed("Dialoge_Speed_Ctrl"):
		ctrlSpeed = false
	dialoge_text.visible_characters = 0
	var phraseActing = []
	for i in input.keys()[0]:
		if i == "1" or i == "2" or i == "3" or i == "4" or i == "5" or i == "6" or i == "7" or i == "8" or i == "9" or i == "0":
			pass
		else:
			phraseActing.append(i)
	phraseActing = ''.join(phraseActing)
	if phraseActing == "Main" or phraseActing == "Second" or phraseActing == "Captain" or phraseActing == "Opponent":
		naming.set_visible(true)
		shade(main_character_icon, false)
		shade(teammate_icon, false)
		shade(another_side_icon, false)
		if phraseActing == "Main":
			character_name_text.text = JSONData.characterData["Characters"][Character.selectedCharacter]["Name"]
			shade(main_character_icon, true)
		if phraseActing == "Second":
			character_name_text.text = JSONData.npcData["NPC"]["Second"][secondName]["Name"]
			shade(teammate_icon, true)
		if phraseActing == "Captain":
			character_name_text.text = JSONData.npcData["NPC"]["Captains"][Character.selectedCaptain]["Name"]
			shade(teammate_icon, true)
		if phraseActing == "Opponent":
			character_name_text.text = opponentName
			shade(another_side_icon, true)
	else:
		naming.set_visible(false)
		if phraseActing == "Narrator":
			shade(main_character_icon, false)
			shade(teammate_icon, false)
			shade(another_side_icon, false)
		character_name_text.text = ""
	dialoge_text.text = input[input.keys()[0]]

func endDialog():
	ctrlSpeed = false
	nextDialoge = false
	stopScript = false
	dialoge_ui.set_visible(false)
	naming.set_visible(false)
	main_character_icon.set_visible(false)
	teammate_icon.set_visible(false)
	another_side_icon.set_visible(false)
	character_name_text.text = ""
	dialoge_text.text = ""
	dialoge_text.visible_characters = 0
	currentDialoge = {}
	currentDialogeStep = 0
	currentDialogeOrder = []
	opponentName = ""
	secondName = ""
	imgEdit = main_character_icon

func MouseDialog():
	if dialoge_text.visible_characters < len(dialoge_text.text):
		dialoge_text.visible_characters = len(dialoge_text.text)
	else:
		nextDialoge = true

func _physics_process(delta):
	if Input.is_action_just_pressed("LMB"):
		MouseDialog()
	
	if Input.is_action_pressed("Dialoge_Speed_Ctrl"):
		ctrlSpeed = true
	
	if Input.is_action_just_released("Dialoge_Speed_Ctrl"):
		ctrlSpeed = false
