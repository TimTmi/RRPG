extends Node2D

onready var button = $Button
onready var sfx = get_node("/root/SFX")
onready var music = get_node("/root/Music")
onready var animation = $AnimationPlayer

func _ready():
	music.play_intro()

func _on_Button_pressed():
	sfx.play_press()
# warning-ignore:return_value_discarded
	get_tree().change_scene("res://Name.tscn")
