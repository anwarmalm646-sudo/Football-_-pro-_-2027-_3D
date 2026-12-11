
extends StaticBody3D

@export var field_width: float = 58.0
@export var field_length: float = 90.0

func _ready() -> void:
    var collision := CollisionShape3D.new()
    var shape := BoxShape3D.new()

    shape.size = Vector3(field_width, 0.2, field_length)
    collision.shape = shape
    collision.position.y = -0.1

    add_child(collision)
