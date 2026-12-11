
extends Node

var home_team_name: String = "RED LIONS"
var away_team_name: String = "WHITE EAGLES"

var home_color: Color = Color.RED
var away_color: Color = Color.WHITE

var team_players: Array[Node3D] = []

func set_team_names(home: String, away: String) -> void:
    home_team_name = home
    away_team_name = away

func set_team_colors(home: Color, away: Color) -> void:
    home_color = home
    away_color = away

func register_player(player: Node3D) -> void:
    if is_instance_valid(player):
        team_players.append(player)

func clear_teams() -> void:
    team_players.clear()

func get_team_name(team_id: int) -> String:
    if team_id == 0:
        return home_team_name
    return away_team_name

func get_team_color(team_id: int) -> Color:
    if team_id == 0:
        return home_color
    return away_color
