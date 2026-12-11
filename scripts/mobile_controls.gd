
extends CanvasLayer

signal move_changed(direction: Vector2)
signal pass_pressed
signal shoot_pressed
signal sprint_changed(active: bool)
signal switch_pressed

func _ready() -> void:
    create_control_buttons()

func create_control_buttons() -> void:
    var pass_button := create_button("PASS", Vector2(-190, -150))
    pass_button.pressed.connect(func(): pass_pressed.emit())

    var shoot_button := create_button("SHOOT", Vector2(-100, -100))
    shoot_button.pressed.connect(func(): shoot_pressed.emit())

    var switch_button := create_button("SWITCH", Vector2(-100, -200))
    switch_button.pressed.connect(func(): switch_pressed.emit())

    var sprint_button := create_button("SPRINT", Vector2(-210, -250))
    sprint_button.button_down.connect(func(): sprint_changed.emit(true))
    sprint_button.button_up.connect(func(): sprint_changed.emit(false))

func create_button(button_text: String, position_offset: Vector2) -> Button:
    var button := Button.new()
    button.text = button_text
    button.custom_minimum_size = Vector2(90, 65)
    button.anchor_left = 1.0
    button.anchor_right = 1.0
    button.anchor_top = 1.0
    button.anchor_bottom = 1.0
    button.offset_left = position_offset.x
    button.offset_right = position_offset.x + 90
    button.offset_top = position_offset.y
    button.offset_bottom = position_offset.y + 65
    add_child(button)
    return button
