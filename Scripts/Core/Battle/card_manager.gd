extends Node2D

const COLLISION_MASK_CARD = 1

var is_hovering_on_card = false
var card_being_selected
var selected_card

var CARD_UI_SCENE = load("res://Scenes/UIs/card_ui.tscn")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _input(event):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.is_pressed():
			var card = raycast_check_for_card()
			if card is Cards:
				if (card.selectable and Character.leftMoves > 0):
					if selected_card:
						selected_card.highlighted = false
					card_being_selected = card
					if selected_card != card_being_selected:
						selected_card = card_being_selected
						card_being_selected.highlighted = true
					else:
						selected_card = null
			else:
				card_being_selected = null
		

func connect_card_signals(card):
	card.connect("hovered", on_hovered_over_card)
	card.connect("hovered_off", on_hovered_off_card)
	
func on_hovered_over_card(card):
	if !is_hovering_on_card:
		is_hovering_on_card = true
		highlight_card(card, true)

func on_hovered_off_card(card):
	highlight_card(card, false)
	var new_card_hovered = raycast_check_for_card()
	if new_card_hovered:
		highlight_card(new_card_hovered, true)
	else:
		is_hovering_on_card = false

func highlight_card(card, hovered):
	if hovered:
		card.card_info.set_visible(true)
		card.scale = Vector2(card.CARD_SCALING + 0.05, card.CARD_SCALING + 0.05)
		card.z_index = 2
	else:
		card.card_info.set_visible(false)
		card.scale = Vector2(card.CARD_SCALING, card.CARD_SCALING)
		card.z_index = 1

func raycast_check_for_card():
	var space_state = get_world_2d().direct_space_state
	var parameters = PhysicsPointQueryParameters2D.new()
	parameters.position = get_global_mouse_position()
	parameters.collide_with_areas = true
	parameters.collision_mask = COLLISION_MASK_CARD
	var result = space_state.intersect_point(parameters)
	if result.size() > 0:
		return result[0].collider.get_parent()
	return null
	
