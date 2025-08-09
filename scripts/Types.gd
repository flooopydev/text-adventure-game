extends Node

enum ItemTypes {
	KEY,
	QUEST_ITEM,
	CLUE,
}

const color_npc = Color("#ff9a94")
const color_item = Color("#94b9ff")
const color_speech = Color("#c3ff94")
const color_location = Color("#faff94")
const color_system = Color("#ffd394")

func wrap_npc_text(text: String) -> String:
	return "[color=#%s]%s[/color]" % [color_npc.to_html(), text]

func wrap_item_text(text: String) -> String:
	return "[color=#%s]%s[/color]" % [color_item.to_html(), text]

func wrap_speech_text(text: String) -> String: # also fixed typo 'seech' -> 'speech'
	return "[color=#%s]%s[/color]" % [color_speech.to_html(), text]

func wrap_location_text(text: String) -> String:
	return "[color=#%s]%s[/color]" % [color_location.to_html(), text]

func wrap_system_text(text: String) -> String:
	return "[color=#%s]%s[/color]" % [color_system.to_html(), text]
