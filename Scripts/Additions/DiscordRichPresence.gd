extends Node

var currentGameState = 0

func updateRichPresence():
	setState(currentGameState)
	gameStatus()
	setCharacter()
	
	DiscordRPC.refresh()

func setState(state: int):
	if state == 0:
		DiscordRPC.details = "In Main Menu"
	if state == 1:
		DiscordRPC.details = "Observing Deepsea Metro"
	if state == 2:
		DiscordRPC.details = "Playing with PDA"
	if state == 3:
		DiscordRPC.details = "Battling"
		
func gameStatus():
	if currentGameState != 0:
		if !Character.team:
			DiscordRPC.state = "Alone (1) - " + str(int(Character.HP)) + "/" + str(int(Character.maxHP)) + " HP"
		else:
			DiscordRPC.state = "In Group (" + str(len(Character.team) + 1) + ")" + str(int(Character.HP)) + "/" + str(int(Character.maxHP)) + " HP"
	else:
		DiscordRPC.state = ""

func setCharacter():
	if currentGameState != 0:
		DiscordRPC.small_image =  "char_icon_" + Character.selectedCharacter.to_lower()
		DiscordRPC.small_image_text = JSONData.characterData["Characters"][Character.selectedCharacter]["Name"]
		
	else:
		DiscordRPC.small_image = "" 
		DiscordRPC.small_image_text = ""

func _ready():
	DiscordRPC.app_id = 1183014325867266088 # Application ID
	setState(currentGameState)
	gameStatus()

	DiscordRPC.large_image = "game_icon_var" + str(randi_range(1, 3))
	DiscordRPC.large_image_text = ""
	

	DiscordRPC.start_timestamp = int(Time.get_unix_time_from_system()) # "02:46 elapsed"

	DiscordRPC.refresh() 

func _process(_delta):
	DiscordRPC.run_callbacks()
