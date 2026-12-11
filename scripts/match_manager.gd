

extends Node

signal score_changed(red_score: int, white_score: int)
signal time_changed(time_text: String)
signal match_finished()

var red_score: int = 0
var white_score: int = 0

@export var match_duration: float = 300.0

var elapsed_time: float = 0.0
var match_over: bool = false

func _process(delta: float) -> void:
    if match_over:
        return

    elapsed_time += delta

    var remaining := maxf(match_duration - elapsed_time, 0.0)
    var minutes := int(remaining) / 60
    var seconds := int(remaining) % 60

    time_changed.emit("%02d:%02d" % [minutes, seconds])

    if elapsed_time >= match_duration:
        match_over = true
        match_finished.emit()

func score_goal(team: int) -> void:
    if match_over:
        return

    if team == 0:
        red_score += 1
    elif team == 1:
        white_score += 1
    else:
        return

    score_changed.emit(red_score, white_score)

func reset_match() -> void:
    red_score = 0
    white_score = 0
    elapsed_time = 0.0
    match_over = false
    score_changed.emit(red_score, white_score)
