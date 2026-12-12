
extends Node

enum Quality {
    LOW,
    MEDIUM,
    HIGH
}

func apply_quality(level: Quality) -> void:
    var viewport := get_viewport()

    if viewport == null:
        return

    match level:
        Quality.LOW:
            Engine.max_fps = 30
            viewport.msaa_3d = Viewport.MSAA_DISABLED

        Quality.MEDIUM:
            Engine.max_fps = 45
            viewport.msaa_3d = Viewport.MSAA_2X

        Quality.HIGH:
            Engine.max_fps = 60
            viewport.msaa_3d = Viewport.MSAA_4X
