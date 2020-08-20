extends Node2D

onready var data = get_node("/root/Data")
onready var icon = $Icon/Icon
onready var spell = $Spell
onready var info = $Info
onready var scroll = $Scroll
var effectInfo = ""
var pos = 50
var distance

func _ready():
	icon.set_texture(load("res://" + data.spell["name"] + ".png"))
	spell.text = data.spell["name"]
	for i in data.spell["effect"]:
		effectInfo = effectInfo.insert(effectInfo.length(),data.get(i+"Info"))
	info.text = data.spell["info"] + "\n\n-----------------\n" + effectInfo

func _on_spellInfo_pressed():
	if info.rect_size.y > 70:
		scroll.visible = true
		distance = info.rect_size.y - 70
		scroll.max_value = distance

func _on_Scroll_value_changed(value):
	info.rect_position.y = pos - value
