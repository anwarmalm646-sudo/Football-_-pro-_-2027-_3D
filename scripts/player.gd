
extends CharacterBody3D

@export var move_speed: float = 6.0
@export var sprint_speed: float = 9.0
@export var jump_strength: float = 4.0

var team_color: Color = Color.RED
var can_move: bool = true

func _physics_process(delta: float) -> void:
    if not can_move:
        return

    var input_dir := Vector2.ZERO

    input_dir.x = Input.get_action_strength("move_right") - Input.get_action_strength("move_left")
    input_dir.y = Input.get_action_strength("move_back") - Input.get_action_strength("move_forward")

    var direction := Vector3(input_dir.x, 0.0, input_dir.y).normalized()

    var speed := sprint_speed if Input.is_action_pressed("sprint") else move_speed

    velocity.x = direction.x * speed
    velocity.z = direction.z * speed

    if not is_on_floor():
        velocity.y -= 18.0 * delta
    else:
        velocity.y = 0.0

    move_and_slide()

func set_team_color(color: Color) -> void:
    team_color = color
    var mesh := get_node_or_null("MeshInstance3D") as MeshInstance3D
    if mesh:
        var material := StandardMaterial3D.new()
        material.albedo_color = team_color
        mesh.material_override = material

