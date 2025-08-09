extends MarginContainer

@onready var input_label: Label = $Rows/IH
@onready var response_label: RichTextLabel = $Rows/Response
@onready var zebra: Panel = $Zebra

func set_text(response: String, input: String = "" ):
	if input == "":
		input_label.queue_free()
	else:
		input_label.text = "  >  " + input
	response_label.text = response
