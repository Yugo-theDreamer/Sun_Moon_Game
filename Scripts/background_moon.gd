extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Moon_Player.global_position = Vector2(400,900)
	$Moon_Player.set_start_position()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
