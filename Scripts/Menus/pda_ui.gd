extends Control

@onready var pda_char_name: Label = %PDA_CharName

@onready var weapon_count: RichTextLabel = %WeaponCount
@onready var card_count: RichTextLabel = %CardCount
@onready var item_count: RichTextLabel = %ItemCount
@onready var art_count: RichTextLabel = %ArtCount


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	updateStorageUI()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func updateStorageUI():
	#ПЕРСОНАЛИЗАЦИЯ ПОД ПЕРСОНАЖА. ПОКА ЧТО PLACEHOLDER
	pda_char_name.text = JSONData.characterData["Characters"][Character.selectedCharacter]["Name"]
	
	weapon_count.text = str(len(GameData.weaponCollection)) + "⚔️"
	card_count.text = str(len(GameData.cardCollection)) + "🂠"
	item_count.text = str(len(GameData.itemCollection)) + "【】"
	art_count.text = str(len(GameData.artifactCollection)) + "❃"
	
