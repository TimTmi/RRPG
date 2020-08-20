extends Control

onready var music = get_node("/root/Music")
onready var sfx = get_node("/root/SFX")
onready var data = get_node("/root/Data")
onready var battle = get_node("/root/Battle")
onready var player = battle.get_node("Player")
onready var enemy = battle.get_node("Enemy")
onready var victory = $Victory
onready var defeat = $Defeat
onready var pause = $Pause
onready var settings = $Settings
onready var profile = $Profile
var stats = ["atk","def","mgc"]



# warning-ignore:unused_signal
signal damage
# warning-ignore:unused_signal
signal burn
# warning-ignore:unused_signal
signal poison
# warning-ignore:unused_signal
signal stun
# warning-ignore:unused_signal
signal rage
# warning-ignore:unused_signal
signal heal
# warning-ignore:unused_signal
signal weaken
# warning-ignore:unused_signal
signal regen
# warning-ignore:unused_signal
signal selfdamage
# warning-ignore:unused_signal
signal freeze



func _ready():
	$Boosts/Attack.visible = data.atk_boost > 0
	$Boosts/Defense.visible = data.def_boost > 0
	$Boosts/HPRegen.visible = data.hp_regen_boost > 0
	$Boosts/MPRegen.visible = data.mp_regen_boost > 0
	$Actions/Magic.disabled = player.mp < data.spell["cost"]
	settings.get_node("Speed").text = data.speed_name[data.i]
	settings.get_node("MusicSlider").value = music.volume_db
	settings.get_node("SFXSlider").value = sfx.volume_db

func show():
	$Actions.visible = true
	$Box.visible = true
	$ProfileButton.visible = true
	$Effects.visible = true
	$Effects2.visible = true

func hide():
	$Actions.visible = false
	$Box.visible = false
	$ProfileButton.visible = false
	$Effects.visible = false
	$Effects2.visible = false



func _on_Button_pressed():
	$DescPanel/Desc.text = ""

func _on_Attack_pressed():
	hide()
	player.set_mp(player.mp + player.max_mp/5)
	enemy.set_hp(enemy.hp - max(1, round(player.atk*(1+data.atk_boost)) + player.rage - enemy.frozen/2))
	player.rage /= 2
	enemy.hurt()
	yield(enemy.animation,"animation_finished")
	#yield(get_tree().create_timer(data.time),"timeout")
	battle.start_events()

func _on_Defend_pressed():
	hide()
	player.set_mp(player.mp + player.max_mp/2)
	sfx.play_press()
	player.def = data.def
	#yield(get_tree().create_timer(data.time),"timeout")
	battle.start_events()

func _on_Magic_pressed():
	sfx.play_press()
	player.set_mp(player.mp - data.spell["cost"])
	hide()
	for i in data.spell["effect"]:
		emit_signal(i, data.spell.get(i+"_multiplier"))
	if "damage" in data.spell["effect"]:
		yield(enemy.get_node("AnimatedSprite/AnimationPlayer"),"animation_finished")
	battle.start_events()

func _on_Pause_pressed():
	sfx.play_press()
	pause.visible = true

func _on_Resume_pressed():
	sfx.play_press()
	pause.visible = false
	settings.visible = false
	profile.visible = false

func _on_Exit_pressed():
	get_tree().quit()

func _on_Settings_pressed():
	sfx.play_press()
	settings.visible = true

func _on_Speed_pressed():
	sfx.play_press()
	if data.i < data.speed.size() - 1:
		data.i += 1
	else:
		data.i = 0
	settings.get_node("Speed").text = data.speed_name[data.i]
	data.time = data.speed[data.i]

func _on_MusicSlider_value_changed(value):
	music.volume_db = value

func _on_SFXSlider_value_changed(value):
	sfx.volume_db = value

func _on_Profile_pressed():
	sfx.play_press()
	profile.get_node("hp").text = "HP : " + str(player.hp) + "/" + str(data.hp)
	profile.get_node("mp").text = "MP : " + str(player.mp) + "/" + str(data.mp)
	profile.get_node("gold").text = str(data.gold) + " G"
	profile.get_node("spell").text = "Spell : " + str(data.spell["name"])
	for i in stats:
		profile.get_node(i).text = i + " : " + str(data.get(i))
		profile.get_node(i).text = profile.get_node(i).text.capitalize()
	profile.visible = true

func _on_spellInfo_pressed():
	sfx.play_press()
	$SpellInfo.visible = true

func _on_Back_pressed():
	sfx.play_press()
	$SpellInfo.visible = false

func _on_Defeat_pressed():
	data.reset()
	music.stop()
# warning-ignore:return_value_discarded
	get_tree().change_scene("res://Menu.tscn")

func _on_Victory_pressed():
	sfx.play_press()
	music.stop()
	if ((data.lvl - 1) % 10 == 0) and (data.lvl > 1):
		data.hp_rate += 1
	if ((data.lvl - 1) % 20 == 0) and (data.lvl > 1):
		data.atk_rate -= 1
	if ((data.lvl - 1) % 5 == 0) and (data.lvl > 1):
# warning-ignore:return_value_discarded
		get_tree().change_scene("res://Stats.tscn")
	else:
	# warning-ignore:return_value_discarded
		get_tree().reload_current_scene()

func _on_Shop_pressed():
	music.stop()
# warning-ignore:return_value_discarded
	get_tree().change_scene("res://Shop.tscn")
