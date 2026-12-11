

extends CharacterBody3D

@export var move_speed: float = 5.5
@export var chase_distance: float = 25.0
@export var defend_distance: float = 8.0

var ball: Node3D
var home_position: Vector3

func _ready() -> void:
    home_position = global_position

func _physics_process(delta: float) -> void:
    if not is_instance_valid(ball):
        return

    var distance := global_position.distance_to(ball.global_position)
    var target_position := home_position

    if distance < chase_distance:
        target_position = ball.global_position

    var direction := target_position - global_position
    direction.y = 0.0

    if direction.length() > defend_distance:
        velocity.x = direction.normalized().x * move_speed
        velocity.z = direction.normalized().z * move_speed
    else:
        velocity.x = 0.0
        velocity.z = 0.0

    velocity.y -= 18.0 * delta
    move_and_slide()

func set_ball(ball_node: Node3D) -> void:
    ball = ball_node
