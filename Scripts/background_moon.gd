extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Moon_Player.global_position = Vector2(400,900)
	$Moon_Player.set_start_position()

const lines: Array[String] = [
	"You found a Sign!",
	"It displays nothing tho...",
	]


#func _unhandled_input(event):
	#if event.is_action_pressed("interact"):
	#	if interaction_area.get_overlapping_bodies().size() > 0:
	#		Interactionlabel.hide_label()


func _on_sign_pressed():
	DialogManager.start_dialog(global_position, lines)
