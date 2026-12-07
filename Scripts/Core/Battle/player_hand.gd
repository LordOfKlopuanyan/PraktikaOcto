extends Node2D

@onready var card_manager: Node2D = %CardManager

const CARD_WIDTH = 260
const HAND_Y_POS = 680

var test = true
var player_hand = []
var center_screen_x


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	center_screen_x = get_viewport_rect().size.x / 2
	
	pass # Replace with function body.

func reverseArray(array: Array):
	var newarray = []
	var i = 0
	while array.size() > i:
		newarray.append(array[array.size() - i - 1])
		i+=1;
	return newarray

func loadHand():
	var card_scene = preload("res://Scenes/UIs/card_ui.tscn")
	var cards = Character.cards.keys()
	if cards.size() > 1:
		cards = reverseArray(cards)
	for card in cards:
		var new_card = card_scene.instantiate()
		new_card.scale = Vector2(new_card.CARD_SCALING, new_card.CARD_SCALING)
		card_manager.add_child(new_card)
		new_card.loadCard(card)
		add_card_to_hand(new_card)
		
func add_card_to_hand(card):
	player_hand.insert(0, card)
	update_hand_positions()

func update_hand_positions():
	for i in range(player_hand.size()):
		var new_postition = Vector2(calculate_card_position(i), HAND_Y_POS)
		var card = player_hand[i]
		move_card_to_pos(card, new_postition)

func calculate_card_position(index):
	var total_width = (player_hand.size() - 1) * CARD_WIDTH
	var x_offset = (center_screen_x + index * CARD_WIDTH - total_width / 2) - get_viewport_rect().size.x / 12
	return x_offset

func move_card_to_pos(card, new_position):
	var tween = get_tree().create_tween()
	tween.tween_property(card, "position", new_position, 0.01)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if test:
		loadHand()
		test = !test
	pass
