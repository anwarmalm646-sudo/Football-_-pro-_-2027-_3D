
extends Node

var music_player: AudioStreamPlayer
var effects_player: AudioStreamPlayer

func _ready() -> void:
    music_player = AudioStreamPlayer.new()
    music_player.bus = "Music"
    add_child(music_player)

    effects_player = AudioStreamPlayer.new()
    effects_player.bus = "Master"
    add_child(effects_player)

func play_music(stream: AudioStream) -> void:
    music_player.stream = stream
    music_player.play()

func play_effect(stream: AudioStream) -> void:
    effects_player.stream = stream
    effects_player.play()

func stop_music() -> void:
    music_player.stop()

func set_volume(value: float) -> void:
    var volume := clampf(value, 0.0, 1.0)
    music_player.volume_linear = volume
    effects_player.volume_linear = volume
