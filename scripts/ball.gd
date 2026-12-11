

extends RigidBody3D

@export var kick_power: float = 12.0
@export var shot_power: float = 22.0

func pass_ball(direction: Vector3) -> void:
    apply_central_impulse(direction.normalized() * kick_power)

func shoot_ball(direction: Vector3) -> void:
    apply_central_impulse(direction.normalized() * shot_power)

func reset_ball() -> void:
    linear_velocity = Vector3.ZERO
    angular_velocity = Vector3.ZERO
    global_position = Vector3(0.0, 0.5, 0.0)
