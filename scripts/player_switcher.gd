
extends Node

var players: Array[Node3D] = []
var selected_index: int = 0

signal player_selected(player: Node3D)

func set_players(new_players: Array[Node3D]) -> void:
    players = new_players
    selected_index = 0

    if not players.is_empty():
        player_selected.emit(players[selected_index])

func switch_next() -> void:
    if players.is_empty():
        return

    selected_index = (selected_index + 1) % players.size()
    player_selected.emit(players[selected_index])

func select_nearest_to_ball(ball: Node3D) -> void:
    if players.is_empty() or not is_instance_valid(ball):
        return

    var nearest_distance := INF

    for i in range(players.size()):
        if not is_instance_valid(players[i]):
            continue

        var distance := players[i].global_position.distance_to(
            ball.global_position
        )

        if distance < nearest_distance:
            nearest_distance = distance
            selected_index = i

    player_selected.emit(players[selected_index])

func get_selected_player() -> Node3D:
    if players.is_empty():
        return null

    if not is_instance_valid(players[selected_index]):
        return null

    return players[selected_index]
