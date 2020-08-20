extends Node2D

onready var data = get_node("/root/Data")
onready var sfx = get_node("/root/SFX")
onready var animation = get_node("/root/Battle/Animation")
onready var max_hp = data.hp
onready var hp = max_hp setget set_hp
onready var max_mp = data.mp
onready var mp = data.mp setget set_mp
onready var atk = data.atk
onready var def = 0
onready var mgc = data.mgc
var rage = 0
var regen = 0

signal hp_change
signal mp_change



func set_hp(new_hp):
	if new_hp > hp:
		animation.play("Heal")
		sfx.play_heal()
	else:
		sfx.play_hit()
	hp = min(new_hp,max_hp)
	emit_signal("hp_change",hp,max_hp)

func set_mp(new_mp):
	mp = min(new_mp,max_mp)
	emit_signal("mp_change",mp,max_mp)
