
extends Control

signal direction_changed(direction: Vector2)

@export var joystick_radius: float = 75.0

var touch_active := false
var touch_position := Vector2.ZERO
var joystick_center := Vector2.ZERO
var knob_position := Vector2.ZERO

func _ready() -> void:
    custom_minimum_size = Vector2(180, 180)
    queue_redraw()

func _gui_input(event: InputEvent) -> void:
    if event is InputEventScreenTouch:
        if event.pressed:
            touch_active = true
            joystick_center = event.position
            update_joystick(event.position)
        else:
            touch_active = false
            knob_position = Vector2.ZERO
            direction_changed.emit(Vector2.ZERO)
            queue_redraw()

    elif event is InputEventScreenDrag and touch_active:
        update_joystick(event.position)

func update_joystick(position: Vector2) -> void:
    var offset := position - joystick_center
    knob_position = offset.limit_length(joystick_radius)

    var direction := knob_position / joystick_radius
    direction_changed.emit(direction)

    queue_redraw()

func _draw() -> void:
    var center := size / 2.0

    draw_circle(center, joystick_radius, Color(1, 1, 1, 0.25))

    var knob := center + knob_position
    draw_circle(knob, 30.0, Color(1, 0.1, 0.1, 0.85))
