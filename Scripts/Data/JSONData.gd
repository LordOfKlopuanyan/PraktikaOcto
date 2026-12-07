extends Node

var textData = {}

var enemyData = {}

var characterData = {}
var weaponData = {}
var cardData = {}
var itemData = {}
var passiveData = {}
var artifactData = {}
var npcData = {}

var npcDialogeData = {}
var storyDialogeData = {}

#Загрузка JSON и доставание из него файлов
var json = "res://Assets/Jsons/"
var language = 'Ru/'

func _ready() -> void:
	textData = load_json_file(json + language + 'text_help.json')
	
	enemyData = load_json_file(json + language + 'enemies.json')
	
	characterData = load_json_file(json + language + 'characters.json')
	weaponData = load_json_file(json + language + 'weapons.json')
	cardData = load_json_file(json + language + 'cards.json')
	itemData = load_json_file(json + language + 'items.json')
	passiveData = load_json_file(json + language + 'passives.json')
	artifactData = load_json_file(json + language + 'artifacts.json')
	npcData = load_json_file(json + language + 'npc.json')
	
	npcDialogeData = load_json_file(json + language + 'npc_dialog.json')
	storyDialogeData = load_json_file(json + language + 'story_dialog.json')

func load_json_file(filePath : String):
	if FileAccess.file_exists(filePath):
		
		var dataFile = FileAccess.open(filePath, FileAccess.READ)
		var parsedResult = JSON.parse_string(dataFile.get_as_text())
		
		if parsedResult is Dictionary:
			return parsedResult
		else:
			print('Error 2 - JSON not readed')
		
	else:
		print('Error 1 - JSON not loaded')
