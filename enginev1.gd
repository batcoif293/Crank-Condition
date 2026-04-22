#first version

extends MeshInstance3D

@onready var body: StaticBody3D = $EngineBody

var is_held := false
var is_installed := false
var install_slot: Node3D = null

func pick_up(hold_point: Node3D) -> void:
    is_held = true
    body.set_collision_layer_value(1, false)
    body.set_collision_mask_value(1, false)
    reparent(hold_point)
    position = Vector3.ZERO
    rotation = Vector3.ZERO

func drop(drop_position: Vector3) -> void:
    is_held = false
    body.set_collision_layer_value(1, true)
    body.set_collision_mask_value(1, true)
    reparent(get_tree().root.get_node("main"))
    global_position = drop_position

func install(slot: Node3D) -> void:
    is_held = false
    is_installed = true
    install_slot = slot
    body.set_collision_layer_value(1, false)
    body.set_collision_mask_value(1, false)
    reparent(slot)
    position = Vector3.ZERO
    rotation = Vector3.ZERO

func uninstall() -> void:
    is_installed = false
    body.set_collision_layer_value(1, true)
    body.set_collision_mask_value(1, true)
    reparent(get_tree().root.get_node("main"))
    global_position = install_slot.global_position + Vector3(0, 0.5, 0)
    install_slot = null
