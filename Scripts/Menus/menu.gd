extends Control

@onready var continue_but: Button = %Continue
@onready var not_continue_but: Button = %NoContinue

func _ready() -> void:
	if Character.selectedCharacter != "":
		continue_but.set_visible(true)
		not_continue_but.set_visible(false)
	else:
		continue_but.set_visible(false)
		not_continue_but.set_visible(true)

func _process(delta: float) -> void:
	pass

#Кнопки меню

func _on_new_game_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/CoreScenes/char_sel.tscn")

func _on_continue_pressed() -> void:
	if Character.selectedCharacter != "":
		DiscordRichPresence.currentGameState = 1
		DiscordRichPresence.updateRichPresence()
		get_tree().change_scene_to_file("res://Scenes/CoreScenes/game.tscn")

func _on_quit_pressed() -> void:
	GameSaver._notification(NOTIFICATION_WM_CLOSE_REQUEST)
