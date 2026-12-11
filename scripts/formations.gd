
extends Node

const FORMATIONS := {
    "4-4-2": [
        Vector3(0, 0, 0),
        Vector3(-18, 0, 12),
        Vector3(-6, 0, 12),
        Vector3(6, 0, 12),
        Vector3(18, 0, 12),
        Vector3(-18, 0, 25),
        Vector3(-6, 0, 25),
        Vector3(6, 0, 25),
        Vector3(18, 0, 25),
        Vector3(-7, 0, 38),
        Vector3(7, 0, 38)
    ],

    "4-3-3": [
        Vector3(0, 0, 0),
        Vector3(-18, 0, 12),
        Vector3(-6, 0, 12),
        Vector3(6, 0, 12),
        Vector3(18, 0, 12),
        Vector3(-12, 0, 25),
        Vector3(0, 0, 25),
        Vector3(12, 0, 25),
        Vector3(-12, 0, 38),
        Vector3(0, 0, 40),
        Vector3(12, 0, 38)
    ]
}

static func get_positions(name: String) -> Array:
    if FORMATIONS.has(name):
        return FORMATIONS[name]
    return FORMATIONS["4-4-2"]

static func get_names() -> Array:
    return FORMATIONS.keys()
