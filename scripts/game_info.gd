extends PanelContainer

@onready var scroll: ScrollContainer = $ScrollContainer
@onready var scrollbar = scroll.get_v_scroll_bar()
@export var max_lines_remebered : int = 30
@onready var history_rows: VBoxContainer = $ScrollContainer/HistoryRows
var max_scroll_length := 0 
const IR = preload("res://scenes/ir.tscn")
var should_zebra := false 

func _ready() -> void:
	scrollbar.changed.connect(_on_scrollbar_changed)
	max_scroll_length = scrollbar.max_value

func _on_scrollbar_changed():
	if max_scroll_length != scrollbar.max_value:
		max_scroll_length = scrollbar.max_value
		scroll.scroll_vertical = max_scroll_length

func _delete_history():
	if history_rows.get_child_count() > max_lines_remebered:
		var rows_to_forget = history_rows.get_child_count() - max_lines_remebered
		for i in range(rows_to_forget):
			history_rows.get_child(i).queue_free()

func create_response(response_text: String):
	var response = IR.instantiate()
	_add_response(response)
	response.set_text(response_text)
 
func create_response_with_input(response_text: String, input_text: String):
	var ir = IR.instantiate()
	_add_response(ir)
	ir.set_text(response_text, input_text)
	
func _add_response(response: Control):
	history_rows.add_child(response)
	if not should_zebra:
		response.zebra.hide()
	should_zebra = !should_zebra
	_delete_history()
	max_scroll_length = scrollbar.max_value
	scroll.scroll_vertical = max_scroll_length
