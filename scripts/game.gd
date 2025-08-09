extends Control

@onready var game_info: PanelContainer = $Bg/MarginContainer/Columns/Rows/GameInfo
@onready var comand_processor: Node = $ComandProcessor
@onready var room_manager: Node = $RoomManager
@onready var player: Node = $Player
@export var max_lines_remebered : int = 30
var max_scroll_length := 0 

func _ready() -> void:
	var side_panel: PanelContainer = $Bg/MarginContainer/Columns/SidePanel
	comand_processor.connect("room_changed", Callable(side_panel, "handle_room_changed"))
	comand_processor.connect("room_updated", Callable(side_panel, "handle_room_updated"))
	game_info.create_response(Types.wrap_system_text("You are Elias Reed, a provincial inspector sent to a remote riverside village to investigate the sudden disappearance of the mayor and several villagers. Explore the silent streets, talk to wary residents, and uncover the dark secret lurking beneath the town’s quiet surface. Type 'help' to see all available commands."))
	var starting_room_response = comand_processor.initialize(room_manager.get_child(0), player)
	game_info.create_response(starting_room_response)

func _on_input_text_submitted(new_text: String) -> void:
	if new_text.is_empty():
		return
	var response = comand_processor.process_command(new_text)
	game_info.create_response_with_input(response, new_text)
