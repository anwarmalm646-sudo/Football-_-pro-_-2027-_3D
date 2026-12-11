
extends Node3D

@export var field_width: float = 58.0
@export var field_length: float = 90.0

func _ready() -> void:
    create_lighting()
    create_grass()
    create_field_lines()

func create_lighting() -> void:
    var light := DirectionalLight3D.new()
    light.rotation_degrees = Vector3(-50, -30, 0)
    light.light_energy = 1.2
    add_child(light)

    var environment := WorldEnvironment.new()
    var env := Environment.new()
    env.background_mode = Environment.BG_SKY
    env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
    env.ambient_light_color = Color(0.65, 0.72, 0.8)
    env.ambient_light_energy = 0.7
    environment.environment = env
    add_child(environment)

func create_grass() -> void:
    var ground := MeshInstance3D.new()
    var mesh := PlaneMesh.new()
    mesh.size = Vector2(field_width, field_length)
    ground.mesh = mesh

    var material := StandardMaterial3D.new()
    material.albedo_color = Color(0.04, 0.32, 0.08)
    ground.material_override = material
    add_child(ground)

func create_field_lines() -> void:
    create_line(Vector3(0, 0.03, 0), Vector3(field_width, 0.03, 0), 0.12)
    create_line(Vector3(-field_width / 2, 0.03, -field_length / 2), Vector3(-field_width / 2, 0.03, field_length / 2), 0.12)
    create_line(Vector3(field_width / 2, 0.03, -field_length / 2), Vector3(field_width / 2, 0.03, field_length / 2), 0.12)

func create_line(start: Vector3, finish: Vector3, thickness: float) -> void:
    var line := MeshInstance3D.new()
    var mesh := BoxMesh.new()
    mesh.size = Vector3(thickness, 0.04, start.distance_to(finish))
    line.mesh = mesh
    line.position = (start + finish) / 2.0
    line.material_override = StandardMaterial3D.new()
    line.material_override.albedo_color = Color.WHITE
    add_child(line)
