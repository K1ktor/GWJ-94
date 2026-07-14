extends CharacterBody2D
class_name BaseEnemy

@export var data : EnemyData

var speed = 50.0

@onready var icon: Sprite2D = $Visuals/Enemy

var player : Player
var knockback : Vector2 = Vector2.ZERO

func _ready() -> void:
	player = get_tree().get_first_node_in_group("Player")
	icon.texture = data.icon

func _physics_process(delta: float) -> void:
	if !player:
		return

	knockback = knockback.move_toward(Vector2.ZERO, delta * 200)

	var dir = (player.global_position - global_position).normalized()
	velocity = dir * speed + knockback

	move_and_slide()

func got_hit(dmg : float, dir : Vector2):
	icon.modulate = Color.WHITE
	knockback = dir * 100

	var current_time: float = Time.get_ticks_msec() / 1000.0
	print(current_time)
	icon.material.set_shader_parameter("hit_time", current_time)
