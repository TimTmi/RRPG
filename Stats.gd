extends Node2D

onready var data = get_node("/root/Data")
onready var sfx = get_node("/root/SFX")
onready var hp = $StatsLabel/HP
onready var mp = $StatsLabel/MP
onready var atk = $StatsLabel/Attack
onready var def = $StatsLabel/Defense
onready var mgc = $StatsLabel/Magic
onready var hpob = $StatsDisplay/HP/OldBar
onready var mpob = $StatsDisplay/MP/OldBar
onready var atkob = $StatsDisplay/Attack/OldBar
onready var defob = $StatsDisplay/Defense/OldBar
onready var mgcob = $StatsDisplay/Magic/OldBar
onready var hpnb = $StatsDisplay/HP/NewBar
onready var mpnb = $StatsDisplay/MP/NewBar
onready var atknb = $StatsDisplay/Attack/NewBar
onready var defnb = $StatsDisplay/Defense/NewBar
onready var mgcnb = $StatsDisplay/Magic/NewBar

var pt = 6
var hp_up = 0
var mp_up = 0
var atk_up = 0
var def_up = 0
var mgc_up = 0
onready var stats = ["hp","mp","atk","def","mgc"]
var random : int

func _ready():
	_update()
	hpob.rect_size.x = data.hp
	mpob.rect_size.x = data.mp
	atkob.rect_size.x = data.atk
	defob.rect_size.x = data.def
	mgcob.rect_size.x = data.mgc

func _on_Button_pressed():
	sfx.play_press()
	if $Button.text == "Upgrade":
		$Button.visible = false
		stats.shuffle()
		for i in stats:
			if i == stats[stats.size()-1]:
				random = pt
			else:
				random = randi()%(pt+1)
			data.set(i,data.get(i)+random)
			set(i+"_up",get(i+"_up")+random)
			pt -= random
		$Button.text = "Start"
		$Button.visible = true
		$ShopButton.visible = true
		_update()
	else:
# warning-ignore:return_value_discarded
		get_tree().change_scene("res://Battle.tscn")

func _update():
	hp.text = "HP : " + str(data.hp) + " (+" + str(hp_up) + ")"
	mp.text = "MP : " + str(data.mp) + " (+" + str(mp_up) + ")"
	atk.text = "Attack : " + str(data.atk) + " (+" + str(atk_up) + ")"
	def.text = "Defense : " + str(data.def) + " (+" + str(def_up) + ")"
	mgc.text = "Magic : " + str(data.mgc) + " (+" + str(mgc_up) + ")"
	hpnb.rect_size.x = data.hp
	mpnb.rect_size.x = data.mp
	atknb.rect_size.x = data.atk
	defnb.rect_size.x = data.def
	mgcnb.rect_size.x = data.mgc

func _on_ShopButton_pressed():
	sfx.play_press()
# warning-ignore:return_value_discarded
	get_tree().change_scene("res://Shop.tscn")
