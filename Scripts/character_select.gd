extends Node2D

#@onready var moon_player: CharacterBody2D = $Moon_Player



func _on_button_moon_mouse_entered() -> void:
	$ColorRect_Moon.color = "#130a2e"
	$Button_Moon/AnimatedSprite2D.scale = Vector2(0.55, 0.55)
	#$Button_Moon/AnimatedSprite2D.animation = "moon_idle_title"

func _on_button_moon_mouse_exited() -> void:
	$ColorRect_Moon.color = "#1c123c"
	$Button_Moon/AnimatedSprite2D.scale = Vector2(0.492, 0.492)
	#$Button_Moon/AnimatedSprite2D.animation = "default"

func _on_button_sun_mouse_entered() -> void:
	$ColorRect_Sun.color = "#fac45c"
	$Button_Sun/SunCharacterEdit.scale = Vector2(0.8, 0.8)

func _on_button_sun_mouse_exited() -> void:
	$ColorRect_Sun.color = "#edb64e"
	$Button_Sun/SunCharacterEdit.scale = Vector2(0.75, 0.75)


func _on_button_moon_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/background_moon.tscn")

func _on_button_sun_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/background_sun.tscn")
