extends PanelContainer

@onready var room_name: Label = $MarginContainer/Rows/TitleSection/RoomNameLabel
@onready var room_discription: Label = $MarginContainer/Rows/RoomDiscriptionLabel
@onready var exit_label: RichTextLabel = $MarginContainer/Rows/ListArea/ExitLabel
@onready var npc_label: RichTextLabel = $MarginContainer/Rows/ListArea/NPCLabel
@onready var item_label: RichTextLabel = $MarginContainer/Rows/ListArea/ItemLabel

func handle_room_changed(new_room):
	room_name.text = new_room.room_name
	room_discription.text = new_room.room_description
	exit_label.text = new_room.get_exit_discription()
	var npc_string = new_room.get_npc_description()
	if npc_string == "":
		npc_label.hide()
	else:
		npc_label.show()
		npc_label.text = npc_string
	var item_string = new_room.get_item_discription()
	if item_string == "":
		item_label.hide()
	else:
		item_label.show()
		item_label.text = item_string

func handle_room_updated(current_room):
	handle_room_changed(current_room)
