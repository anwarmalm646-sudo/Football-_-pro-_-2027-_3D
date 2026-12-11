

extends Camera3D

@export var follow_speed: float = 5.0
@export var camera_height: float = 24.0
@export var camera_distance: float = 30.0

var target: Node3D

func _process(delta: float) -> void:
    if not is_instance_valid(target):
        return

    var desired_position := target.global_position + Vector3(
        0.0,
        camera_height,
        camera_distance
    )

    global_position = global_position.lerp(
        desired_position,
        clampf(follow_speed * delta, 0.0, 1.0)
    )

    look_at(target.global_position, Vector3.UP)

func follow_player(player: Node3D) -> void:
    target = player
