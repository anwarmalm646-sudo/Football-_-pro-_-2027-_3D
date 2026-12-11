
extends Node

@export var pass_power: float = 12.0
@export var shot_power: float = 24.0
@export var long_shot_power: float = 32.0

func pass_ball(ball: RigidBody3D, direction: Vector3) -> void:
    if not is_instance_valid(ball):
        return

    if direction.length_squared() < 0.001:
        return

    ball.apply_central_impulse(direction.normalized() * pass_power)

func shoot_ball(ball: RigidBody3D, direction: Vector3) -> void:
    if not is_instance_valid(ball):
        return

    if direction.length_squared() < 0.001:
        return

    var shot_direction := direction.normalized()
    shot_direction.y = maxf(shot_direction.y, 0.12)
    shot_direction = shot_direction.normalized()

    ball.apply_central_impulse(shot_direction * shot_power)

func long_shot(ball: RigidBody3D, direction: Vector3) -> void:
    if not is_instance_valid(ball):
        return

    if direction.length_squared() < 0.001:
        return

    ball.apply_central_impulse(
        direction.normalized() * long_shot_power
    )
