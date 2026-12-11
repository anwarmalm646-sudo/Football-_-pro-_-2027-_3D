
extends Node3D

@export var goal_width: float = 7.32
@export var goal_height: float = 2.44
@export var goal_depth: float = 2.0

func _ready() -> void:
    create_posts()
    create_crossbar()
    create_net_frame()

func create_posts() -> void:
    create_bar(
        Vector3(-goal_width / 2.0, goal_height / 2.0, 0),
        Vector3(0.15, goal_height, 0.15)
    )

    create_bar(
        Vector3(goal_width / 2.0, goal_height / 2.0, 0),
        Vector3(0.15, goal_height, 0.15)
    )

func create_crossbar() -> void:
    create_bar(
        Vector3(0, goal_height, 0),
        Vector3(goal_width, 0.15, 0.15)
    )

func create_net_frame() -> void:
    create_bar(
        Vector3(0, goal_height / 2.0, -goal_depth),
        Vector3(goal_width, 0.12, 0.12)
    )

    create_bar(
        Vector3(-goal_width / 2.0, goal_height / 2.0, -goal_depth),
        Vector3(0.12, goal_height, 0.12)
    )

    create_bar(
        Vector3(goal_width / 2.0, goal_height / 2.0, -goal_depth),
        Vector3(0.12, goal_height, 0.12)
    )

func create_bar(pos: Vector3, dimensions: Vector3) -> void:
    var bar := MeshInstance3D.new()
    var mesh := BoxMesh.new()
    mesh.size = dimensions
    bar.mesh = mesh
    bar.position = pos

    var material := StandardMaterial3D.new()
    material.albedo_color = Color.WHITE
    bar.material_override = material

    add_child(bar)
