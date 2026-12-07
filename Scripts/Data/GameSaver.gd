extends Node

var save_path = "user://pda_data.kurs"
var savedData = {}
var loadedData = {}
var jsonData = {}

func save_data():
	
	savedData = {
		"Character" : Character.selectedCharacter,
		#"CharacterCaptain" : Character.selectedCaptain,
		#"CharacterMaxHp" : Character.maxHP,
		#"CharacterHp" : Character.HP,
		#"CharacterPDA" : Character.PDA,
		#"CharacterWeapons" : Character.weapons,
		#"CharacterItems" : Character.items,
		#"CharacterPassives" : Character.passives,
		#"CharacterArtifacts" : Character.artifacts,
		#"CharacterCards" : Character.cards,
		#"CharacterTeam" : Character.team,
		#
		#"CardCollection" : GameData.cardCollection,
		#"ArtifactCollection" : GameData.artifactCollection,
		#"ItemCollection" : GameData.itemCollection,
		#"WeaponCollection" : GameData.itemCollection
	}
	
	
	jsonData = JSON.stringify(savedData, "\t")
	save(jsonData)

func applyData(data: Dictionary):
	if data.has("Character"):
		if data["Character"] != null:
			Character.selectedCharacter = data["Character"]
		else:
			#Нельзя продолжить если нет имени персонажа, то есть он умер
			reset_parameters()
			
	"""
	
	РАССКОМЕНТИТЬ И СДЕЛАТЬ СЕЙВ
	
	
	
	if data.has("CharacterCaptain"):
		Character.selectedCaptain = data["CharacterCaptain"]
	if data.has("CharacterHp"):
		Character.maxHP = data["CharacterMaxHp"]
	if data.has("CharacterHp"):
		Character.HP = data["CharacterHp"]
	if data.has("CharacterPDA"):
		Character.PDA = data["CharacterPDA"]
	if data.has("CharacterWeapons"):
		Character.weapons = data["CharacterWeapons"]
	if data.has("CharacterItems"):
		Character.items = data["CharacterItems"]
	if data.has("CharacterPassives"):
		Character.passives = data["CharacterPassives"]
	if data.has("CharacterArtifacts"):
		Character.artifacts = data["CharacterArtifacts"]
	if data.has("CharacterCards"):
		Character.cards = data["CharacterCards"]
	if data.has("CharacterTeam"):
		Character.team = data["CharacterTeam"]
		
		
	if data.has("CardCollection"):
		GameData.cardCollection = data["CardCollection"]
	if data.has("ArtifactCollection"):
		GameData.artifactCollection = data["ArtifactCollection"]
	if data.has("ItemCollection"):
		GameData.itemCollection = data["ItemCollection"]
	if data.has("WeaponCollection"):
		GameData.weaponCollection = data["WeaponCollection"]

	"""
	
func save(dict: String):
	var file = FileAccess.open(save_path, FileAccess.WRITE)
	if file:
		file.store_string(dict)
		file.close()
	else:
		print('Error in writing')

func load_data():
	if FileAccess.file_exists(save_path):
		var file = FileAccess.open(save_path, FileAccess.READ)
		jsonData = file.get_as_text()
		file.close()
		
		loadedData = JSON.parse_string(jsonData)
		if loadedData is Dictionary:
			applyData(loadedData)
		else:
			print('Error loading data')
	else:
		print('No savefile')

#Сбрасывает файлы при новой игре
func reset_parameters():
	Character.selectedCharacter = ""
	Character.selectedCaptain = ""
	GameData.cardCollection = {}
	GameData.artifactCollection = {}
	GameData.itemCollection = {}
	GameData.weaponCollection = {}

func _ready() -> void:
	get_tree().set_auto_accept_quit(false)
	load_data()
	
func _notification(what):
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		save_data()
		get_tree().quit()
