extends Node2D

func _on_PlayerStats_hp_change(hp,max_hp):
	$HP.rect_size.x = hp * 86 / max_hp

func _on_Player_mp_change(mp,max_mp):
	$MP.rect_size.x = mp * 86 / max_mp
