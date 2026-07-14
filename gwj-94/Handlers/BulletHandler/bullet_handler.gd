extends Node2D
class_name BulletHandler

var bullet_scene: PackedScene = preload("res://Entieties/Bullet/bullet.tscn")

const POOL_SIZE := 1
var _pool: Array[Bullet] = []

func _ready() -> void:
	_init_pool()
	Events.spawn_bullet.connect(_spawn_bullet)

func _init_pool() -> void:
	for i in POOL_SIZE:
		var bullet: Bullet = bullet_scene.instantiate()
		bullet.set_process(false)
		bullet.set_physics_process(false)
		bullet.visible = false
		add_child(bullet)
		_pool.append(bullet)

func _get_bullet() -> Bullet:
	for bullet in _pool:
		if not bullet.visible:
			return bullet
	# Pool exhausted — grow it by one
	var bullet: Bullet = bullet_scene.instantiate()
	add_child(bullet)
	_pool.append(bullet)
	return bullet

func _spawn_bullet(from: Vector2, to: Vector2, friendly: bool) -> void:
	var bullet := _get_bullet()
	bullet.dir = (to - from).normalized()
	bullet.friendly = friendly
	bullet.global_position = from
	bullet.visible = true
	bullet.set_process(true)
	bullet.set_physics_process(true)

# Call this from the Bullet script when the bullet finishes (hit or timeout)
func return_bullet(bullet: Bullet) -> void:
	bullet.visible = false
	bullet.set_process(false)
	bullet.set_physics_process(false)
