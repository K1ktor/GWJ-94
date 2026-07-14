extends Area2D
class_name Bullet

var dir : Vector2
var friendly : bool

var life_time : float = 5.0
var dmg : float = 10

@onready var visuals: Node2D = $Visuals
signal disabled()

func _ready() -> void:
	Events.add_to_group.emit(visuals, "PP")

func _physics_process(delta: float) -> void:
	life_time -= delta
	if life_time <= 0.0:
		disable()
		return

	if !visuals.visible:
		visuals.visible = true

	global_position += dir

func disable() -> void:
	visuals.visible = false
	disabled.emit()
	life_time = 1.0
	set_process(false)
	set_physics_process(false)
	visible = false


func _on_body_entered(body: Node2D) -> void:
	if !visible:
		return

	if friendly:
		if body is BaseEnemy:
			body.got_hit(dmg, dir)
			disable()
		return

	if body is Player:
		pass
