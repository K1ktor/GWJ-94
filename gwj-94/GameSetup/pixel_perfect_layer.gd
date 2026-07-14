extends CanvasLayer

@export var main_camera : Camera2D
@export var pp_camera : Camera2D

@onready var sub_viewport: SubViewport = $SubViewport

func _ready() -> void:
	Events.add_to_group.connect(_add_to_pp_group)
	await get_tree().process_frame

	var pixel_perfect_stuff: Array = get_tree().get_nodes_in_group("PP")
	for thing in pixel_perfect_stuff:
		thing.call_deferred("reparent", sub_viewport, true)

func _add_to_pp_group(node : Node, group_name : String):
	if group_name != "PP": return
	node.call_deferred("reparent", sub_viewport, true)

func _process(delta: float) -> void:
	if !pp_camera or !main_camera: return
	pp_camera.set_global_transform(main_camera.get_global_transform())
