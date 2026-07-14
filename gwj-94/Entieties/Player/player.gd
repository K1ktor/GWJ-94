extends CharacterBody2D
class_name Player 

const SPEED = 50.0
var lerp_value = 200.0

@export var data : PlayerData

var bullet : PackedScene = preload("res://Entieties/Bullet/bullet.tscn")

func _physics_process(delta: float) -> void:
	var direction = Input.get_vector("left", "right", "up", "down").normalized()

	if direction:
		velocity = direction * SPEED
	else:
		velocity = velocity.move_toward(Vector2.ZERO, delta * lerp_value)
	var mouse_pos = get_viewport().get_camera_2d().get_global_mouse_position()

	move_and_slide()
	look_at(mouse_pos)

	if Input.is_action_just_pressed("LMB"):
		Events.spawn_bullet.emit(global_position, mouse_pos, true)
