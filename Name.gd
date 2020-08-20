extends Node2D

onready var label = $Label
onready var line = $LineEdit
onready var button = $Button
onready var data = get_node("/root/Data")
onready var sfx = get_node("/root/SFX")

func _on_Button_pressed():
	sfx.play_press()
	if line.text.length() > 0:
		if button.text == "Enter":
			label.text = "Confirm your name"
			button.text = "Confirm"
		elif button.text == "Confirm":
			data.id = line.text
# warning-ignore:return_value_discarded
			get_tree().change_scene("res://Stats.tscn")
	else:
		label.text = "ENTER YOUR NAME"
		button.text = "Enter"
