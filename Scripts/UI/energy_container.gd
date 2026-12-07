extends Node2D
@onready var energy_num: RichTextLabel = %EnergyNum

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	energy_num.text = str(Character.energy)
	if Character.energy >= Character.maxEnergy:
		energy_num.add_theme_color_override("default_color", Color("#07691e"))
	elif Character.energy <= 0:
		energy_num.add_theme_color_override("default_color", Color("#8a2f1d"))
	else:
		energy_num.add_theme_color_override("default_color", Color("#ffffff"))
