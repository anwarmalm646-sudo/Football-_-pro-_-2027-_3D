
extends CanvasLayer

@onready var score_label: Label = $Score
@onready var time_label: Label = $MatchTime

func update_score(red_score: int, white_score: int) -> void:
    score_label.text = "RED  %d - %d  WHITE" % [
        red_score,
        white_score
    ]

func update_time(time_text: String) -> void:
    time_label.text = time_text

func show_message(message: String) -> void:
    time_label.text = message
