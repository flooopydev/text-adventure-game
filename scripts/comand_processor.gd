extends Node

signal room_changed(new_room)
signal room_updated(current_room)
@onready var animation: AnimationPlayer = $"../AnimationPlayer"
@onready var audio: AudioStreamPlayer2D = $"../AudioStreamPlayer2D"

var current_room = null 
var player = null

func initialize(starting_room, player) -> String:
	self.player = player
	return change_room(starting_room)

func process_command(input : String):
	var words = input.split(" ", false)
	if words.size() == 0:
		return "Error, no words were parsed."
	var first_word  =  words[0].to_lower()
	var second_word = ""
	var third_word := ""
	if words.size() > 1:
		second_word  =  words[1].to_lower()
	if words.size() > 2:
		third_word = words[2].to_lower()
	match first_word:
		"go":
			return go(second_word)
		"take":
			return take(second_word)
		"drop":
			return drop(second_word)
		"inventory":
			return Inventory()
		"inspect":
			return Inspect(second_word)
		"use":
			return Use(second_word, third_word)
		"talk":
			return Talk(second_word)
		"give":
			return Give(second_word, third_word)
		"help":
			return help()
		_:
			return Types.wrap_system_text("Unrecognized Command - please try again.")

# ONE WORD COMMANDS

func Inventory() -> String:
	return player.get_inventory_list()

func help() -> String:
	var help = ["You can use these commands: ",
		" go " + Types.wrap_location_text("[location]"),
		" take " + Types.wrap_item_text("[item]"),
		" drop " + Types.wrap_item_text("[item]"),
		" use " + Types.wrap_item_text("[item]") + " " + Types.wrap_location_text("[location]") ,
		" talk " + Types.wrap_npc_text("[npc]"),
		" give " + Types.wrap_npc_text("[npc]") + " " + Types.wrap_item_text("[item]"),
		" inspect " + Types.wrap_item_text("[item]"),
		" inventory",
		" help"
	]
	var help_string = "\n".join(help)
	return help_string

# TWO WORD COMMANDS

func Talk(second_word: String) -> String:
	if second_word == "":
		return Types.wrap_system_text("Talk to who?")
	for npc in current_room.npcs:
		if npc.npc_name.to_lower() == second_word:
			var dialog = npc.postquest_dialog if npc.quest_item_recived else npc.initial_dialog
			return Types.wrap_npc_text(npc.npc_name + ": ") + Types.wrap_speech_text("\"" + dialog + "\"")
	return "There is no " + Types.wrap_npc_text(second_word) + " here."

func Inspect(second_word: String) -> String:
	if second_word == "":
		return Types.wrap_system_text("inspect what?")
	for item in player.inventory:
		if second_word.to_lower() == item.item_name.to_lower():
			if item.item_discription == "":
				return "You see nothing unusual about the " + Types.wrap_item_text(second_word) + "."
			else:
				return item.item_discription
	for item in current_room.items:
		if second_word.to_lower() == item.item_name.to_lower():
			if item.item_discription == "":
				return "You see nothing unusual about the " + Types.wrap_item_text(second_word) + " here."
			else:
				return item.item_discription
	return "There is no " + Types.wrap_item_text(second_word) + " here or in your inventory."

func go(second_word: String) -> String:
	if second_word == "":
		return Types.wrap_system_text("Go Where?")
	if current_room.exits.keys().has(second_word):
		if current_room.room_name == "a forest path":
			end_game()
			return ""
		var exit = current_room.exits[second_word]
		if exit.is_locked:
			return "The way " + Types.wrap_location_text(second_word) + " is currently" + Types.wrap_system_text(" locked!")
		var change_response = change_room(exit.get_other_room(current_room))
		var strings = ["You go " + Types.wrap_location_text(second_word) + ".", change_response]
		var output_text = "\n".join(strings)
		return output_text
	else:
		return "This room has no " + Types.wrap_location_text(second_word) + " exit."

func take(second_word: String) -> String:
	if second_word == "":
		return Types.wrap_system_text("Take What?")
	for item in current_room.items:
		if second_word.to_lower() == item.item_name.to_lower():
			current_room.remove_item(item)
			player.take_item(item)
			emit_signal("room_updated", current_room)
			return "You take the " + Types.wrap_item_text(second_word) + "."
	return "There is no " + Types.wrap_item_text(second_word) + " here."

func drop(second_word: String) -> String:
	if second_word == "":
		return Types.wrap_system_text("Drop What?")
	for item in player.inventory:
		if second_word.to_lower() == item.item_name.to_lower():
			player.drop_item(item)
			current_room.add_item(item)
			emit_signal("room_updated", current_room)
			return "You drop the " + Types.wrap_item_text(item.item_name) + "."
	return "You don't have anything called " + Types.wrap_item_text(second_word) + "."

# THREE WORD COMMANDS

func Use(second_word: String, third_word: String) -> String:
	if second_word == "":
		return Types.wrap_system_text("use What?")
	if third_word == "":
		return Types.wrap_system_text("Use it on what?")
	for item in player.inventory:
		if second_word.to_lower() == item.item_name.to_lower():
			match item.item_type:
				Types.ItemTypes.KEY:
					if current_room.exits.has(third_word):
						var exit = current_room.exits[third_word]
						if exit == item.use_value:
							exit.is_locked = false
							player.drop_item(item)
							return "You use a " + Types.wrap_item_text(second_word) + " to unlock the way to " + Types.wrap_location_text(exit.get_other_room(current_room).room_name) + "."
						else:
							return "The " + Types.wrap_item_text(second_word) + " doesn't work on the " + Types.wrap_location_text(third_word) + " exit."
					else:
						return "There's no exit called " + Types.wrap_location_text(third_word) + " here."
				_:
					return Types.wrap_system_text("you cannot use that item try 'give' or 'inspect' instead.")
	return "You don't have a " + Types.wrap_item_text(second_word) + "."

func Give(second_word: String, third_word: String) -> String:
	if second_word == "":
		return Types.wrap_system_text("Give it to who?")
	if third_word == "":
		return Types.wrap_system_text("Give what?")
	var item_to_give: Item = null
	var reward_message := false 
	for item in player.inventory:
		if third_word.to_lower() == item.item_name.to_lower():
			item_to_give = item
			break
	if item_to_give == null:
		return "You don't have a " + Types.wrap_item_text(third_word) + "."
	for npc in current_room.npcs:
		if second_word.to_lower() == npc.npc_name.to_lower():
			if npc.quest_item != null and item_to_give.item_name.to_lower() == npc.quest_item.item_name.to_lower():
				npc.quest_item_recived = true
				if npc.quest_reward != null:
					var reward = npc.quest_reward
					if "is_locked" in reward:
						reward.is_locked = false
				if npc.reward != null:
					reward_message = true
					player.take_item(npc.reward)
				player.drop_item(item_to_give)
				if reward_message:
					return "You give the " + Types.wrap_item_text(third_word) + " to " + Types.wrap_npc_text(npc.npc_name) + " and " + Types.wrap_npc_text(npc.npc_name) + " gave you a " + Types.wrap_item_text(npc.reward.item_name) + "."
				else:
					return "You give the " + Types.wrap_item_text(third_word) + " to " + Types.wrap_npc_text(npc.npc_name) + "."
			else:
				return Types.wrap_npc_text(npc.npc_name) + " doesn't want that item."
	return "There is no one here called " + Types.wrap_npc_text(second_word) + "."

# OTHER FUNTIONALITY
func change_room(new_room: Room) -> String:
	current_room = new_room
	emit_signal("room_changed", new_room)
	return new_room.get_full_description()

func end_game():
	audio.stop()
	animation.stop()
	animation.play("fade")
	audio.play()
	await audio.finished
	get_tree().quit()
