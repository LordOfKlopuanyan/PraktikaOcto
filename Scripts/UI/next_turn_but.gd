extends Node2D
@onready var next_turn: Button = %NextTurn

signal next_turn_ready

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_parent().connect_turn_signal(self)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_next_turn_pressed() -> void:
	emit_signal("next_turn_ready")
