

extends Node3D

const FIELD_LENGTH := 90.0
const FIELD_WIDTH := 58.0

func _ready() -> void:
    create_field()
    create_players()
    create_ball()
    create_camera()
    print("Football Pro 2027 started!")

func create_field() -> void:
    var ground := MeshInstance3D.new()
    var mesh := BoxMesh.new()
    mesh.size = Vector3(FIELD_WIDTH, 0.2, FIELD_LENGTH)
    ground.mesh = mesh

    var material := StandardMaterial3D.new()
    material.albedo_color = Color(0.05, 0.38, 0.12)
    ground.material_override = material
    add_child(ground)

func create_players() -> void:
    for team in range(2):
        for i in range(11):
            var player := MeshInstance3D.new()
            var mesh := CapsuleMesh.new()
            player.mesh = mesh
            player.position = Vector3(
                -18.0 + float(i % 4) * 12.0,
                1.0,
                -30.0 + float(i / 4) * 10.0
            )
            var material := StandardMaterial3D.new()
            material.albedo_color = Color.RED if team == 0 else Color.WHITE
            player.material_override = material
            add_child(player)

func create_ball() -> void:
    var ball := MeshInstance3D.new()
    var mesh := SphereMesh.new()
    mesh.radius = 0.38
    mesh.height = 0.76
    ball.mesh = mesh
    ball.position.y = 0.5

    var material := StandardMaterial3D.new()
    material.albedo_color = Color.WHITE
    ball.material_override = material
    add_child(ball)

func create_camera() -> void:
    var camera := Camera3D.new()
    camera.position = Vector3(0, 30, 38)
    camera.rotation_degrees = Vector3(-38, 0, 0)
    camera.current = true
    add_child(camera)
