extends Node2D
@onready var enemy_anim: AnimatedSprite2D = %EnemyAnim

@onready var info_box: VBoxContainer = %InfoBox
@onready var info_box_canvas: CanvasGroup = $InfoBoxCanvas

@onready var enemy_name: Label = $InfoBoxCanvas/InfoBox/Name
@onready var hp_bar: ProgressBar = %HP_Enemy
@onready var hp_value: Label = %HP_EnemyValue

var currentAnim = "idle"

@onready var hitbox: CollisionShape2D = %CollisionShape2D

var myName = ""
var HP = 0
var HPmax = 0

const INFOBOXOFFSET = 40 

signal action_to_enemy

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_parent().connect_enemy_signal(self)

func loadEnemy(enemy: Dictionary):
	#Загрузка текстуры и статов
	myName = enemy["Name"]
	HP = enemy["HP"]
	HPmax = enemy["HPmax"]
	var animation = load("res://Assets/Animations/Characters/Battle/Enemy/" + enemy["ID"] + "/" + str(enemy["Animation"]) + ".tres")
	enemy_anim.sprite_frames = animation
	
	#Расположение информации
	info_box_canvas.position.x = enemy_anim.position.x
	info_box_canvas.position.y = enemy_anim.position.y - (140 * enemy_anim.scale.y) + (enemy_anim.sprite_frames.get_frame_texture("Idle",0).get_height() * enemy_anim.scale.y)
	#info_box_canvas.scale = enemy_anim.scale
	
	#Добавление данных
	enemy_name.text = myName
	hp_bar.max_value = HPmax
	hp_bar.value = HP
	hp_value.text = str(int(round(HP))) + "/" + str(int(round(HPmax)))
	
	#Проигрывание анимации
	currentAnim = "idle"
	enemy_anim.animation = "Idle"
	enemy_anim.play("Idle")
	
	hitbox.shape.size = enemy_anim.sprite_frames.get_frame_texture("Idle", 0).get_size()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if currentAnim == "idle":
		enemy_anim.play("Idle")
	
	enemy_name.text = myName
	hp_bar.max_value = HPmax
	hp_bar.value = HP
	hp_value.text = str(int(round(HP))) + "/" + str(int(round(HPmax)))
	
	if HP < 1:
		get_parent().commitDeath(self)

func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.is_pressed():
			emit_signal("action_to_enemy", self)
	
