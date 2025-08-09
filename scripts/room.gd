@tool
extends PanelContainer
class_name Room

var _room_name: String = "Room Name"
var _room_description: String = "This is the description of the room."

@export var room_name: String:
	set(value): set_room_name(value)
	get: return get_room_name()
@export_multiline var room_description: String:
	set(value): set_room_description(value)
	get: return get_room_description()

var exits: Dictionary = {}
var npcs: Array = []
var items: Array = []

func set_room_name(new_name: String) -> void:
	_room_name = new_name
	if has_node("MarginContainer/Rows/RoomName"):
		$MarginContainer/Rows/RoomName.text = new_name
func set_room_description(new_description: String) -> void:
	_room_description = new_description
	if has_node("MarginContainer/Rows/RoomName"):
		$MarginContainer/Rows/RoomDescription.text = new_description

func get_room_name() -> String:
	return _room_name
func get_room_description() -> String:
	return _room_description

func get_npc_description() -> String:
	if npcs.size() == 0:
		return ""
	var npc_names = []
	for npc in npcs:
		npc_names.append(npc.npc_name)
	return "You notice: " + Types.wrap_npc_text(" & ".join(npc_names))

func add_item(item: Item):
	items.append(item)

func add_npc(npc: NPC):
	npcs.append(npc)

func remove_item(item: Item):
	items.erase(item)

func get_full_description() -> String:
	var full_discription = [get_room_discription()]
	full_discription.append(get_exit_discription())
	var npc_discription = get_npc_description()
	if npc_discription != "":
		full_discription.append(npc_discription)
	var item_discription = get_item_discription()
	if item_discription != "":
		full_discription.append(item_discription)
	var full_discription_string = "\n".join(full_discription)
	return full_discription_string

func get_room_discription() -> String:
	return "You are now in: " + Types.wrap_location_text(room_name) + ". " + room_description

func get_item_discription() -> String:
	if items.size() == 0:
		return ""
	var item_names = []
	for item in items:
		item_names.append(item.item_name)
	return "You see: " + Types.wrap_item_text(" & ".join(item_names))

func get_exit_discription() -> String:
	var exit_keys = exits.keys()
	return "Exits: " + Types.wrap_location_text(" & ".join(exit_keys))

func connect_exit_unlocked(direction: String, room, room2_name_override = null):
	return _connect_exit(direction, room, false, room2_name_override)

func connect_exit_locked(direction: String, room, room2_name_override = null):
	return _connect_exit(direction, room, true, room2_name_override)

func _connect_exit(direction: String, room, is_locked: bool = false, room2_name_override = null):
	var exit = Exit.new()
	exit.room_1 = self
	exit.room_2 = room
	exit.is_locked = is_locked
	exits[direction] = exit
	if room2_name_override != null:
		room.exits[room2_name_override] = exit
	else:
		match direction:
			"left":
				room.exits["right"] = exit
			"right":
				room.exits["left"] = exit
			"forward":
				room.exits["back"] = exit
			"back":
				room.exits["forward"] = exit
			"path":
				room.exits["back"] = exit
			"inside":
				room.exits["outside"] = exit
			"north":
				room.exits["south"] = exit
			"east":
				room.exits["west"] = exit
			"west":
				room.exits["east"] = exit
			"south":
				room.exits["north"] = exit
			"up":
				room.exits["down"] = exit
			"upstairs":
				room.exits["downstairs"] = exit
			"outside":
				room.exits["inside"] = exit
			_:
				printerr("Tried to connect invalid direction: %s", direction)
	return exit
