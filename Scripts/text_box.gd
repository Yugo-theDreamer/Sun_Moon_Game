extends MarginContainer


@onready var label = $MarginContainer/Label
@onready var timer = $LetterdisplayTimer

const MAX_WIDTH = 1000

var text = ""
var letter_index = 0

var letter_time = 0.03
var space_time = 0.06
var punctuationr_time = 0.2

signal finished_displaying()

func display_text(text_to_display: String):
	text = text_to_display
	label.text = text_to_display
	
	await resized
	custom_minimum_size.x = min(size.x, MAX_WIDTH)
	
	if size.x > MAX_WIDTH:
		label.autowrap_mode = TextServer.AUTOWRAP_WORD
		await resized # wait for x resize
		await resized # wait for yresize
		custom_minimum_size.y = size.y
	
	global_position = Vector2()
	
	label.text = ""
	_display_letter()

func _display_letter():
	label.text += text[letter_index]
	
	letter_index += 1
	if letter_index >= text.length():
		finished_displaying.emit()
		return
		
	match text[letter_index]:
		"!",".",",","?":
			timer.start(punctuationr_time)
		" ":
			timer.start(space_time)
		_:
			timer.start(letter_time)

func _on_letterdisplay_timer_timeout() -> void:
	_display_letter()
