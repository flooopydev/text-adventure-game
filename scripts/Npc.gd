extends Resource
class_name NPC

@export var npc_name : String = "Name"
@export var quest_item : Item
@export var reward : Item
@export_multiline var initial_dialog : String = "..."
@export_multiline var postquest_dialog : String = "..."
var quest_item_recived := false
var quest_reward = null
func _ready():
	if reward != null:
		quest_reward = reward
