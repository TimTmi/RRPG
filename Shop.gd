extends Node2D

onready var data = get_node("/root/Data")
onready var music = get_node("/root/Music")
onready var sfx = get_node("/root/SFX")
onready var animation = $AnimationPlayer

const item = ["Book", "StatsUp", "Attack", "Defense", "Boosts"]
const itemname = ["Spell", "Stats", "Attack", "Defense", "Boosts"]
var size = item.size()-1
var page = 0

var random : int
var spell : String
const common = ["Fire", "Heal", "Stun", "Weaken"]
const rare = ["Poison", "Rage", "Regen", "Vampire"]
const epic = ["Thunder", "Explosion", "Toxin","Freeze"]
const legendary = ["Infinity"]
const mythical = ["Infinity"]

const particles = [3, 6, 10, 13]
const atk_boost = [0.1, 0.2, 0.5, 1.0]
const def_boost = [0.1, 0.2, 0.3, 0.5]
const hp_regen_boost = [0.1, 0.2, 0.3, 0.4]
const mp_regen_boost = [0.1, 0.2, 0.3, 0.5]



func _ready():
	music.play_wii()

func _update():
	$Spell/Items/Gold.text = str(data.gold) + " G"
	$Stats/Items/Gold.text = str(data.gold) + " G"
	$Boosts/Items/Gold.text = str(data.gold) + " G"



func _on_Continue_pressed():
	sfx.play_press()
	music.stop()
# warning-ignore:return_value_discarded
	get_tree().change_scene("res://Battle.tscn")

func _on_LeftArrow_pressed():
	sfx.play_press()
	get_node("Main/" +item[page]).visible = false
	if page == 0:
		page = size
	else:
		page -= 1
	get_node("Main/" +item[page]).visible = true
	$Main/ItemName.text = itemname[page]

func _on_RightArrow_pressed():
	sfx.play_press()
	get_node("Main/" +item[page]).visible = false
	if page == size:
		page = 0
	else:
		page += 1
	get_node("Main/" +item[page]).visible = true
	$Main/ItemName.text = itemname[page]

func _on_Book_pressed():
	sfx.play_press()
	_update()
	if data.gold < 500:
		$Spell/Items/Exotic.disabled = true
		if data.gold < 250:
			$Spell/Items/Rare.disabled = true
			if data.gold < 100:
				$Spell/Items/Common.disabled = true
	$Main.visible = false
	$Spell.visible = true

func _on_Boosts_pressed():
	sfx.play_press()
	_update()
	if data.gold < 250:
		$Boosts/Items/Button.disabled = true
		$Boosts/Items/Button2.disabled = true
		$Boosts/Items/Button3.disabled = true
		$Boosts/Items/Button4.disabled = true
	$Main.visible = false
	$Boosts.visible = true

func _on_StatsUp_pressed():
	sfx.play_press()
	_update()
	if data.gold < 500:
		$Stats/Items/Button3.disabled = true
		if data.gold < 250:
			$Stats/Items/Button2.disabled = true
			if data.gold < 100:
				$Stats/Items/Button.disabled = true
	$Main.visible = false
	$Stats.visible = true

func _on_Attack_pressed():
	sfx.play_press()
	_update()
	$Attack.visible = true

func _on_Defense_pressed():
	sfx.play_press()



func _on_Back_pressed():
	sfx.play_press()
	$Spell.visible = false
	$Stats.visible = false
	$Attack.visible = false
	$Boosts.visible = false
	$Main.visible = true

func _on_Back2_pressed():
	sfx.play_press()
	_update()
	$Spell/Open.visible = false
	$Spell/Items.visible = true
	$Stats/Upgrade.visible = false
	$Stats/Items.visible = true
	$Stats/Upgrade/Back.visible = false
	$Stats/Upgrade/Upgrade.visible = true
	$Boosts/Open.visible = false
	$Boosts/Items.visible = true



func _on_Common_pressed():
	sfx.play_press()
	data.gold -= 100
	random = randi()%100 + 1
	if random <= 90:
		spell = common[randi()%common.size()]
		$Spell/Open/Spell.set("custom_colors/font_color", Color8(255,255,255))
		$Spell/Open/Effect.play("Common")
	elif random < 100:
		spell = rare[randi()%rare.size()]
		$Spell/Open/Spell.set("custom_colors/font_color", Color8(0,130,255))
		$Spell/Open/Effect.play("Rare")
	else:
		spell = mythical[randi()%mythical.size()]
		$Spell/Open/Spell.set("custom_colors/font_color", Color8(130,255,0))
		$Spell/Open/Effect.play("Mythical")
	data.change_spell(spell)
	$Spell/Open/Spell.text = "Congratulations!\nYou got " + spell
	animation.play("Open")

func _on_Rare_pressed():
	sfx.play_press()
	data.gold -= 250
	if randi()%100 + 1 <= 90:
		spell = rare[randi()%rare.size()]
		$Spell/Open/Spell.set("custom_colors/font_color", Color8(0,130,255))
		$Spell/Open/Effect.play("Rare")
	else:
		spell = epic[randi()%epic.size()]
		$Spell/Open/Spell.set("custom_colors/font_color", Color8(255,130,0))
		$Spell/Open/Effect.play("Epic")
	data.change_spell(spell)
	$Spell/Open/Spell.text = "Congratulations!\nYou got " + spell
	animation.play("Open")

func _on_Epic_pressed():
	sfx.play_press()
	data.gold -= 500
	if randi()%100 + 1 <= 90:
		spell = epic[randi()%epic.size()]
		$Spell/Open/Spell.set("custom_colors/font_color", Color8(255,130,0))
		$Spell/Open/Effect.play("Epic")
	else:
		spell = legendary[randi()%legendary.size()]
		$Spell/Open/Spell.set("custom_colors/font_color", Color8(255,0,255))
		$Spell/Open/Effect.play("Legendary")
	data.change_spell(spell)
	$Spell/Open/Spell.text = "Congratulations!\nYou got " + spell
	animation.play("Open")



func _on_Upgrade_pressed():
	$Stats/Items.visible = false



func _on_Boost_pressed(boost, change, text):
	sfx.play_press()
	$Boosts/Items.visible = false
	data.gold -= 100
	random = randi()%get(boost).size()
	data.set(boost,get(boost)[random])
	$Boosts/Open/Boost.text = "Boost: " + change + str(get(boost)[random]*100) + "% " + text
	$Boosts/Open/Particles.amount = particles[random]
	$Boosts/Open.visible = true
