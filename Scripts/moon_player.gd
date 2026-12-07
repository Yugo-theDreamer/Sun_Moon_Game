extends CharacterBody2D

var speed = 300
var click_position = Vector2()
var target_position = Vector2()

@onready var sperrzone = get_node("../Sperrzone")

func set_start_position():
	click_position = global_position
	velocity = Vector2.ZERO


@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

#Deadzone check:
func _physics_process(delta):
	if Input.is_action_just_pressed("left_click"):
		var mouse_pos = get_global_mouse_position()

		var query = PhysicsPointQueryParameters2D.new()
		query.position = mouse_pos
		query.collide_with_areas = true
		query.collide_with_bodies = false
		query.collision_mask = sperrzone.collision_layer

		var result = get_world_2d().direct_space_state.intersect_point(query)

		var klick_erlaubt = true

		for hit in result:
			if hit.collider == sperrzone:
				klick_erlaubt = false
				break

		if klick_erlaubt:
			click_position = mouse_pos
			
		
	#movement initiated:
	if global_position.distance_to(click_position) > 3:
		target_position = (click_position - global_position).normalized()
		velocity = target_position * speed
		animated_sprite_2d.animation = "moon_walk"
	
		#flip character:
		if velocity.x > 0:
			$AnimatedSprite2D.flip_h = false
		elif velocity.x < 0:
			$AnimatedSprite2D.flip_h = true
		
		
		move_and_slide()
	
	#movement stop:
	else:
		velocity = Vector2.ZERO
		animated_sprite_2d.animation = "moon_idle"
