extends Control

#Переключение между эквипом и описанием
@onready var description_block: ScrollContainer = %DescriptionBlock
@onready var equipment_block: ScrollContainer = %EquipmentBlock
#Переменные для персонажей
@onready var title: Label = %Title
@onready var naming: Label = %Naming
@onready var description: Label = %Description
@onready var health: Label = %Health
@onready var energy: Label = %Energy
@onready var moves: Label = %Moves
@onready var speed: Label = %Speed
@onready var gimmick: Label = %Gimmick
@onready var character_icon: Sprite2D = %CharacterIcon

@onready var weapon_n_block: MarginContainer = %WeaponNBlock
@onready var weapon_name: Label = %WeaponName
@onready var weapon_d_block: MarginContainer = %WeaponDBlock
@onready var weapon_desc: Label = %WeaponDesc


@onready var items_n_block: MarginContainer = %ItemsNBlock
@onready var items_header: Label = %ItemsHeader
@onready var items_d_block: MarginContainer = %ItemsDBlock
@onready var items: Label = %Items

@onready var passives_n_block: MarginContainer = %PassivesNBlock
@onready var passives_header: Label = %PassivesHeader
@onready var passives_d_block: MarginContainer = %PassivesDBlock
@onready var passives_description: Label = %PassivesDescription

@onready var artifacts_n_block: MarginContainer = %ArtifactsNBlock
@onready var artifacts_header: Label = %ArtifactsHeader
@onready var artifacts_d_block: MarginContainer = %ArtifactsDBlock
@onready var artifacts: Label = %Artifacts

@onready var pda_have: Label = %PDA
@onready var cards_num: Label = %Cards_Num

# Создание и подгрузка всего персонажа (позже изменить на начального в _ready)
#Заменить на иконки подписи ХП, ЭН и остальные, доделать оружки и другую инфу отдельн
#JSONData.characterData["Characters"]["Sophy"]["Name"]
#CHARACTER ICON ДОЛЖЕН СОЧИТАТЬСЯ

func loadCharacter(characterLoading: String):
	title.text = JSONData.characterData["Characters"][characterLoading]["Title"]
	naming.text = JSONData.characterData["Characters"][characterLoading]["Name"]
	description.text = JSONData.characterData["Characters"][characterLoading]["Description"]
	health.text = str(int(JSONData.characterData["Characters"][characterLoading]["Health"])) + ' HP'
	energy.text = str(int(JSONData.characterData["Characters"][characterLoading]["Energy"])) + ' EN'
	moves.text = str(int(JSONData.characterData["Characters"][characterLoading]["Moves"])) + ' MV'
	speed.text = str(int(JSONData.characterData["Characters"][characterLoading]["Speed"])) + ' SP'
	gimmick.text = JSONData.characterData["Characters"][characterLoading]["Gimmick"]
	if JSONData.characterData["Characters"][characterLoading]["EquipmentWeapon"] != "":
		weapon_name.text = JSONData.weaponData["Weapons"][JSONData.characterData["Characters"][characterLoading]["EquipmentWeapon"]]["Name"]
		weapon_desc.text = JSONData.weaponData["Weapons"][JSONData.characterData["Characters"][characterLoading]["EquipmentWeapon"]]["Description"]
		weapon_d_block.set_visible(true)
	else:
		weapon_name.text = JSONData.weaponData["Weapons"]["None"]["Name"]
		weapon_desc.text = JSONData.weaponData["Weapons"]["None"]["Description"]
		weapon_d_block.set_visible(false)
	if JSONData.characterData["Characters"][characterLoading]["EquipmentItems"] != "":
		items_n_block.set_visible(true)
		items_d_block.set_visible(true)
		var itemsNames = JSONData.characterData["Characters"][characterLoading]["EquipmentItems"]
		itemsNames = itemsNames.split(', ')
		var itemsDescriptions = JSONData.characterData["Characters"][characterLoading]["EquipmentItems"]
		itemsDescriptions = itemsDescriptions.split(', ')
		var itemsText = ""
		var i = 0
		for item in itemsNames:
			if i + 1 == len(itemsNames):
				itemsText += "● " + JSONData.itemData["Items"][item]["Name"] + '\n' + JSONData.itemData["Items"][item]["Description"]
			else:
				itemsText += "● " + JSONData.itemData["Items"][item]["Name"] + '\n' + JSONData.itemData["Items"][item]["Description"] + '\n\n'
			i+=1
		items.text = itemsText
	else:
		items_n_block.set_visible(false)
		items_d_block.set_visible(false)
	if JSONData.characterData["Characters"][characterLoading]["EquipmentPassives"] != "":
		passives_n_block.set_visible(true)
		passives_d_block.set_visible(true)
		var passivesNames = JSONData.characterData["Characters"][characterLoading]["EquipmentPassives"]
		passivesNames = passivesNames.split(', ')
		var passivesDescriptions = JSONData.characterData["Characters"][characterLoading]["EquipmentPassives"]
		passivesDescriptions = passivesDescriptions.split(', ')
		var passivesText = ""
		var i = 0
		for passive in passivesNames:
			if i + 1 == len(passivesNames):
				passivesText += claimRarity(JSONData.passiveData["Passives"][passive]["Rarity"], passive) + JSONData.passiveData["Passives"][passive]["Name"] + '\n' + JSONData.passiveData["Passives"][passive]["Description"]
			else:
				passivesText += claimRarity(JSONData.passiveData["Passives"][passive]["Rarity"], passive) + JSONData.passiveData["Passives"][passive]["Name"] + '\n' + JSONData.passiveData["Passives"][passive]["Description"] + '\n\n'
			i+=1
		passives_description.text = passivesText
	else:
		passives_n_block.set_visible(false)
		passives_d_block.set_visible(false)
	if JSONData.characterData["Characters"][characterLoading]["EquipmentArtifacts"] != "":
		artifacts_n_block.set_visible(true)
		artifacts_d_block.set_visible(true)
		var artifactsNames = JSONData.characterData["Characters"][characterLoading]["EquipmentArtifacts"]
		artifactsNames = artifactsNames.split(', ')
		var artifactsDescriptions = JSONData.characterData["Characters"][characterLoading]["EquipmentArtifacts"]
		artifactsDescriptions = artifactsDescriptions.split(', ')
		var artifactsText = ""
		var i = 0
		for artifact in artifactsNames:
			var slot = JSONData.textData["TextHelper"]["ArtifactSlots"][JSONData.artifactData["Artifacts"][artifact]["Slot"]]
			if i + 1 == len(artifactsNames):
				artifactsText += "■ " + JSONData.artifactData["Artifacts"][artifact]["Name"] + ' — ' + slot + '\n' + JSONData.artifactData["Artifacts"][artifact]["Description"]
			else:
				artifactsText += "■ " + JSONData.artifactData["Artifacts"][artifact]["Name"] + ' — ' + slot + '\n' + JSONData.artifactData["Artifacts"][artifact]["Description"] + '\n\n'
			i+=1
		artifacts.text = artifactsText
	else:
		artifacts_n_block.set_visible(false)
		artifacts_d_block.set_visible(false)
		
	if JSONData.characterData["Characters"][characterLoading]["PDA"]:
		pda_have.add_theme_color_override("font_color", "#40eb07")
	else:
		pda_have.add_theme_color_override("font_color", "#bd1335")
	var number_of_cards = 0
	for card in JSONData.characterData["Characters"][characterLoading]["Cards"]:
		number_of_cards += int(JSONData.characterData["Characters"][characterLoading]["Cards"][card])
	cards_num.text = str(number_of_cards)
	
	character_icon.texture = load("res://Assets/Sprites/Characters/Story/" + JSONData.characterData["Characters"][characterLoading]["Image"])


var characterOnScreen = JSONData.characterData["Characters"]
var selected = 0
var selectedMax = len(JSONData.characterData["Characters"].keys())

func _ready() -> void:
	loadCharacter(characterOnScreen.keys()[selected])

func _process(delta: float) -> void:
	pass

func claimRarity(rarity: float, passive):
	var string = ""
	while rarity > 0:
		if JSONData.passiveData["Passives"][passive]["Unique"]:
			string += "⊛"
		else:
			if JSONData.passiveData["Passives"][passive]["Status"] == "Positive":
				string += "☆"
			else:
				string += "⛧"
		rarity -= 1
	string += ' '
	return str(string)

#==============КНОПКИ================

#Старт игры
func startGame():
	#если не работает перенести в меню
	GameSaver.reset_parameters()
	
	Character.selectedCharacter = characterOnScreen.keys()[selected]
	Character.maxHP = int(JSONData.characterData["Characters"][Character.selectedCharacter]["Health"])
	Character.HP = int(JSONData.characterData["Characters"][Character.selectedCharacter]["Health"])
	Character.maxEnergy = int(JSONData.characterData["Characters"][Character.selectedCharacter]["Energy"])
	Character.maxMoves = int(JSONData.characterData["Characters"][Character.selectedCharacter]["Moves"])
	Character.PDA = JSONData.characterData["Characters"][Character.selectedCharacter]["PDA"]
	Character.weapons = JSONData.characterData["Characters"][Character.selectedCharacter]["EquipmentWeapon"]
	Character.items = JSONData.characterData["Characters"][Character.selectedCharacter]["EquipmentItems"]
	Character.passives = JSONData.characterData["Characters"][Character.selectedCharacter]["EquipmentPassives"]
	Character.artifacts = JSONData.characterData["Characters"][Character.selectedCharacter]["EquipmentArtifacts"]
	Character.cards = JSONData.characterData["Characters"][Character.selectedCharacter]["Cards"]
	Character.team = JSONData.characterData["Characters"][Character.selectedCharacter]["Team"]
	
	DiscordRichPresence.currentGameState = 1
	DiscordRichPresence.updateRichPresence()
	get_tree().change_scene_to_file("res://Scenes/CoreScenes/game.tscn")

func _on_game_start_pressed() -> void:
	startGame()

#Показ описания/снаряги

func enableDescription():
	description_block.set_visible(true)
	equipment_block.set_visible(false)

func enableEquipment():
	description_block.set_visible(false)
	equipment_block.set_visible(true)

func _on_desc_pressed() -> void:
	enableDescription()

func _on_equip_pressed() -> void:
	enableEquipment()

#Листание персонажей

func scrollLeft():
	selected -= 1
	if selected <= -1:
		selected = selectedMax - 1
	loadCharacter(characterOnScreen.keys()[selected])

func scrollRight():
	selected += 1
	if selected >= selectedMax:
		selected = 0
	loadCharacter(characterOnScreen.keys()[selected]) 

func resetMenu():
	selected = 0
	enableDescription()
	loadCharacter(characterOnScreen.keys()[selected]) 

func _on_scroll_left_pressed() -> void:
	scrollLeft()

func _on_scroll_right_pressed() -> void:
	scrollRight()

func goBack():
	resetMenu()
	get_tree().change_scene_to_file("res://Scenes/CoreScenes/menu.tscn")

func _on_escape_button_pressed() -> void:
	goBack()

func _input(event):
	if event is InputEventKey:
		if Input.is_key_pressed(KEY_A):
			scrollLeft()
		if Input.is_key_pressed(KEY_D):
			scrollRight()
		if Input.is_key_pressed(KEY_Q):
			enableDescription()
		if Input.is_key_pressed(KEY_E):
			enableEquipment()
		if Input.is_key_pressed(KEY_R):
			resetMenu()
		if Input.is_key_pressed(KEY_SPACE):
			startGame()
		if Input.is_key_pressed(KEY_ESCAPE):
			goBack()
