extends Node2D
@onready var player_anim: AnimatedSprite2D = %PlayerAnim

@onready var info_box: VBoxContainer = %InfoBox
@onready var info_box_canvas: CanvasGroup = $InfoBoxCanvas

@onready var player_name: Label = %Name
@onready var hp_bar: ProgressBar = %HP_Player
@onready var hp_value: Label = %HP_PlayerValue

var myName = ""
var HP = 0
var HPmax = 0

var currentAnim = "idle"

const INFOBOXOFFSET = 40 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func loadPlayer(character: Dictionary):
	myName = character["Name"]
	HP = Character.HP
	HPmax = Character.maxHP
	var animation = load("res://Assets/Animations/Characters/Battle/Player/" + Character.selectedCharacter + "/" + str(character["Animation"]) + ".tres")
	player_anim.sprite_frames = animation
	
	info_box_canvas.position.x = player_anim.position.x
	info_box_canvas.position.y = player_anim.position.y - (140 * player_anim.scale.y) + (player_anim.sprite_frames.get_frame_texture("Idle",0).get_height() * player_anim.scale.y)
	
	player_name.text = myName
	hp_bar.max_value = HPmax
	hp_bar.value = HP
	hp_value.text = str(int(round(HP))) + "/" + str(int(round(HPmax)))
	
	#player_anim.animation = "Idle"
	currentAnim = "idle"
	player_anim.play("Idle")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if currentAnim == "idle":
		player_anim.play("Idle")
	
	hp_bar.max_value = Character.maxHP
	hp_bar.value = Character.HP
	hp_value.text = str(int(round(Character.HP))) + "/" + str(int(round(Character.maxHP)))
