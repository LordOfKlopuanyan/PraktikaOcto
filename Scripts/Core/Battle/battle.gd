extends Node2D

@onready var point1: Node2D = %Point
@onready var point2: Node2D = %Point2
@onready var point3: Node2D = %Point3
@onready var point4: Node2D = %Point4
@onready var point5: Node2D = %Point5

var enemy = preload("res://Scenes/Battle/EnemyBattle.tscn")
var next_turn_button = preload("res://Scenes/UIs/next_turn_but.tscn")

@onready var card_manager: Node2D = %CardManager
@onready var player_battle: Node2D = $PlayerBattle

var numOfEnemies = 0
var points = []
var enemies = []

# Called when the node enters the scene tree for the first time.
func battleStart(enemies_value: int, enemyIDs: Dictionary):
	print(Character.cards)
	print(Character.battlecards)
	Character.energy = Character.maxEnergy
	Character.battlecards = (Character.cards).duplicate()
	Character.maxMovesBattle = Character.maxMoves
	Character.leftMoves = Character.maxMovesBattle
	player_battle.loadPlayer(JSONData.characterData["Characters"][Character.selectedCharacter])
	
	numOfEnemies = enemies_value
	
	points.append(point1.global_position)
	points.append(point2.global_position)
	points.append(point3.global_position)
	points.append(point4.global_position)
	points.append(point5.global_position)
	
	for number in numOfEnemies:
		var new_enemy = enemy.instantiate()
		#var new_position = points[number].position
		
		self.add_child(new_enemy)
		if (enemyIDs.values()[number])[0] == "Repeat":
			var keyrepeat = (enemyIDs.values()[number])[1]
			new_enemy.loadEnemy(JSONData.enemyData["Enemies"][enemyIDs.values()[keyrepeat]][enemyIDs.keys()[keyrepeat]])
		else:
			new_enemy.loadEnemy(JSONData.enemyData["Enemies"][enemyIDs.values()[number]][enemyIDs.keys()[number]])
		new_enemy.position = points[number]
		enemies.append(new_enemy)

func commitDeath(deadEnemy: Node2D):
	for enem in enemies:
		if deadEnemy == enem:
			enemies.erase(enem)
			#Пока что враги удаляются при смерти, потом заменить на получение награды и анимацию смерти, и только потом удаление
			deadEnemy.queue_free()
			numOfEnemies -= 1

func _ready() -> void:
	battleStart(3,
	{
		"Stickman" : "Basic",
		"Rep1" : ["Repeat", 0],
		"Rep2" : ["Repeat", 0]
	})
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func nextTurn():
	Character.leftMoves = Character.maxMovesBattle
	if Character.energy < Character.maxEnergy:
		Character.energy += 1
	if are_all_values_zero(Character.battlecards):
		var rand = randi_range(0, Character.battlecards.size() - 1)
		Character.battlecards[Character.battlecards.keys()[rand]] += 1

func are_all_values_zero(dict: Dictionary) -> bool:
	for value in dict.values():
		if value != 0:
			return false
	return true

func action_to_enemy(enemy):
	if not is_instance_valid(card_manager.selected_card):
		return
	var Card = card_manager.selected_card
	if Card.usageCost > Character.energy:
		return
	if Character.leftMoves <= 0:
		return
	Character.battlecards[Card.cardname] -= 1
	Character.leftMoves -= 1
	if Character.battlecards[Card.cardname] <= 0 or Character.leftMoves <= 0:
		Card.highlighted = false
		card_manager.selected_card = null
		card_manager.card_being_selected = null
	Character.energy -= Card.usageCost
	var i = 0
	for skill in Card.skillsType:
		var rang = Card.skillsNumbers[i].split("~")
		var result = randi_range(int(rang[0]), int(rang[1]))
		if skill == "Attack":
			#Игрок проигрывает атаку
			enemy.HP -= result
			
			player_battle.currentAnim = "atck"
			player_battle.player_anim.play("Attack")
			player_battle.player_anim.animation_finished.connect(switchToIdle)
		if skill == "Defence":
			pass
		if skill == "Evade":
			pass
		i += 1

func switchToIdle():
	player_battle.currentAnim = "idle"

func connect_turn_signal(button):
	button.connect("next_turn_ready", nextTurn)

func connect_enemy_signal(enemy):
	enemy.connect("action_to_enemy", action_to_enemy)
