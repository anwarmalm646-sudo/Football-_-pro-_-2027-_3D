
extends Node

enum Quality {
    LOW,
    MEDIUM,
    HIGH
}

static func apply_quality(level: Quality) -> void:
    match level:
        Quality.LOW:
            Engine.max_fps = 30
            RenderingServer.viewport_set_msaa_3d(
                get_viewport_id(), RenderingServer.VIEWPORT_MSAA_DISABLED
            )

        Quality.MEDIUM:
            Engine.max_fps = 45

        Quality.HIGH:
            Engine.max_fps = 60
            RenderingServer.viewport_set_msaa_3d(
                get_viewport_id(), RenderingServer.VIEWPORT_MSAA_2X
            )

static func get_viewport_id() -> int:
    return RenderingServer.get_default_viewport()
