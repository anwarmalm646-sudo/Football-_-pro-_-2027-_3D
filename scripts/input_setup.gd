
extends Node

static func setup_controls() -> void:
    var actions := {
        "move_left": KEY_A,
        "move_right": KEY_D,
        "move_forward": KEY_W,
        "move_back": KEY_S,
        "pass": KEY_K,
        "shoot": KEY_J,
        "sprint": KEY_SHIFT,
        "switch_player": KEY_TAB
    }

    for action_name in actions:
        if not InputMap.has_action(action_name):
            InputMap.add_action(action_name)

        var event := InputEventKey.new()
        event.physical_keycode = actions[action_name]
        InputMap.action_add_event(action_name, event)

static func clear_controls() -> void:
    Input.action_release("move_left")
    Input.action_release("move_right")
    Input.action_release("move_forward")
    Input.action_release("move_back")
    Input.action_release("pass")
    Input.action_release("shoot")
    Input.action_release("sprint")
    Input.action_release("switch_player")
