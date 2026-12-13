
extends CanvasLayer

signal start_match_pressed
signal settings_pressed
signal quit_pressed

func _ready() -> void:
    create_menu()

func create_menu() -> void:
    var background := ColorRect.new()
    background.color = Color(0.02, 0.12, 0.07, 0.95)
    background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    add_child(background)

    var title := Label.new()
    title.text = "FOOTBALL PRO 2027"
    title.position = Vector2(0, 120)
    title.size = Vector2(800, 80)
    title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    title.add_theme_font_size_override("font_size", 42)
    background.add_child(title)

    add_menu_button(background, "PLAY", 260, _on_play_pressed)
    add_menu_button(background, "SETTINGS", 350, _on_settings_pressed)
    add_menu_button(background, "EXIT", 440, _on_exit_pressed)

func add_menu_button(parent: Control, button_text: String, y: float, action: Callable) -> void:
    var button := Button.new()
    button.text = button_text
    button.position = Vector2(300, y)
    button.size = Vector2(200, 65)
    button.add_theme_font_size_override("font_size", 24)
    button.pressed.connect(action)
    parent.add_child(button)

func _on_play_pressed() -> void:
    emit_signal("start_match_pressed")

func _on_settings_pressed() -> void:
    emit_signal("settings_pressed")

func _on_exit_pressed() -> void:
    emit_signal("quit_pressed")
