extends Node2D

onready var hp_bar = $Bar

func _on_Enemy_hp_change(new_hp,max_hp):
	$Bar.rect_size.x = new_hp * 86 / max_hp
