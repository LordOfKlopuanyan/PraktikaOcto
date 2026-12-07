extends Node2D
class_name Cards

@onready var card: Sprite2D = %Card

@onready var card_info: PanelContainer = %CardInfo

@onready var naming: Label = %Name
@onready var cost: Label = %Cost
@onready var amount: Label = %Amount
@onready var key_actions: Label = %KeyActions
@onready var key_weapon: Label = %KeyWeapon
#==
@onready var spec_eff: RichTextLabel = %SpecEff
@onready var skill_1: HBoxContainer = %Skill1
@onready var skill_2: HBoxContainer = %Skill2
@onready var skill_3: HBoxContainer = %Skill3
@onready var attack_show: RichTextLabel = %AttackShow
@onready var attack_desc: RichTextLabel = %AttackDesc
@onready var attack_show_2: RichTextLabel = %AttackShow2
@onready var attack_desc_2: RichTextLabel = %AttackDesc2
@onready var attack_show_3: RichTextLabel = %AttackShow3
@onready var attack_desc_3: RichTextLabel = %AttackDesc3

var hover = false
var actions = ""
var keyweap = ""

var skillsType = []
var skillsNumbers = []

var cardname = ""
var cardamount = 0
var usageCost = 0
var highlighted = false

var selectable = true

const CARD_SCALING = 1 # 1 for normal size

signal hovered
signal hovered_off

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# Все карты должны быть коннекнуты к кард манагеру
	get_parent().connect_card_signals(self)
	if card.material is ShaderMaterial:
		card.material.resource_local_to_scene = true
		card.material.set_shader_parameter("outline_thickness", 0)
	
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if highlighted:
		if card.material is ShaderMaterial:
			card.material.set_shader_parameter("outline_thickness", 3)
	else:
		if card.material is ShaderMaterial:
			card.material.set_shader_parameter("outline_thickness", 0)
	
	cardamount = int(Character.battlecards[cardname])
	amount.text = "x" + str(cardamount)
	
	if cardamount <= 0:
		selectable = false
		self.modulate = Color(0.4, 0.3, 0.3, 1.0)
	else:
		selectable = true
		self.modulate = Color(1.0, 1.0, 1.0, 1.0)

func find_action(which: String):
	if which == "Attack":
		return "⚔"
	if which == "Defend":
		return "🛡️"
	if which == "Evade":
		return "💨"

func loadCard(cardID: String):
	cardname = cardID
	
	naming.text = JSONData.cardData["Cards"][cardname]["Name"]
	if naming.text.length() < 10:
		naming.add_theme_font_size_override("font_size", 32)
	else:
		if naming.text.length() < 25:
			naming.add_theme_font_size_override("font_size", 24)
		else:
			naming.add_theme_font_size_override("font_size", 16)

	usageCost = int(JSONData.cardData["Cards"][cardname]["Cost"])
	cost.text = str(usageCost)
	
	cardamount = int(Character.battlecards[cardname])
	amount.text = "x" + str(cardamount)
	
	#Картинки для карт к сожалению ноу, надо сделать будет потом
	#!Редкость будет менять декор карты, пока его нет!
	
	#Нужно дополнять - действия
	actions = ""
	for action in JSONData.cardData["Cards"][cardname]["Action"]:
		actions += find_action(action)
	key_actions.text = actions
	
	#Нужно дополнять - ключевые оружия
	keyweap = JSONData.cardData["Cards"][cardname]["KeywordWeapon"]
	#Общие key-оружия
	if keyweap == "HandWeapons":
		keyweap = "🗡"
	#key-оружия
	if keyweap == "Axe":
		keyweap = "🪓"
	
	key_weapon.text = keyweap
	
	var speceff = JSONData.cardData["Cards"][cardname]["SpecEff"]
	if speceff:
		spec_eff.text = ""
	else: 
		spec_eff.text = ""
	
	#Показывает до 3х скиллов
	skillsType = JSONData.cardData["Cards"][cardname]["Action"]
	skillsNumbers = JSONData.cardData["Cards"][cardname]["ActionNum"]
	if len(skillsType) > 0:
		attack_show.text = find_action(skillsType[0]) + "\n[b]" + skillsNumbers[0] + "[/b]"
		# ТУТ РАБОТАТЬ БУДЕТ ТЕКСТ ОПИРАЯСЬ НА ЭФФЕКТЫ
		#attack_desc.text = 
		skill_1.set_visible(true)
		
	if len(skillsType) > 1:
		attack_show_2.text = find_action(skillsType[1]) + "\n[b]" + skillsNumbers[1] + "[/b]"
		skill_2.set_visible(true)
		
	if len(skillsType) > 2:
		attack_show_3.text = find_action(skillsType[2]) + "\n[b]" + skillsNumbers[2] + "[/b]"
		skill_3.set_visible(true)

func _on_area_2d_mouse_entered() -> void:
	emit_signal("hovered", self)

func _on_area_2d_mouse_exited() -> void:
	emit_signal("hovered_off", self)
