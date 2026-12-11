

extends Node

var move_direction := Vector2.ZERO
var sprinting := false

func get_movement() -> Vector3:
    return Vector3(move_direction.x, 0.0, move_direction.y).normalized()

func set_direction(direction: Vector2) -> void:
    move_direction = direction.limit_length(1.0)

func stop_movement() -> void:
    move_direction = Vector2.ZERO

func set_sprinting(value: bool) -> void:
    sprinting = value
