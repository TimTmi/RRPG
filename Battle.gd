extends Node2D

onready var player = $Player
onready var enemy = $Enemy
onready var ui = $UI
onready var data = get_node("/root/Data")
onready var sfx = get_node("/root/SFX")
onready var music = get_node("/root/Music")
var count = 0

signal done



func start_events():
	player.set_mp(player.mp + round(player.max_mp*data.mp_regen_boost))
	$UI/Actions/Magic.disabled = player.mp < data.spell["cost"]
	if player.regen > 0 or data.hp_regen_boost > 0:
		player.set_hp(player.hp + player.regen + round(player.max_hp*data.hp_regen_boost))
		player.regen /= 2
	$UI/Effects2/Regen.visible = player.regen > 0
	$UI/Effects2/Rage.visible = player.rage > 0
	if enemy.hp > 0:
		enemy.handle_effects()
		yield(enemy , "executed_effects")
		yield(get_tree().create_timer(data.time),"timeout")
	if enemy.hp > 0:
		if enemy.stun > 0 or enemy.frozen > 0:
			enemy.stun -= 1
			enemy.frozen /= 2
			ui.get_node("Effects/Stun").visible = enemy.stun > 0
			ui.get_node("Effects/Frozen").visible = enemy.frozen > 0
			start_player_turn()
		else:
			start_enemy_turn()
	else:
		yield($Enemy/AnimatedSprite/AnimationPlayer,"animation_finished")
		yield(get_tree().create_timer(data.time),"timeout")
		ui.victory.get_node("Shop").visible = data.lvl %5 != 0
		data.lvl += 1
		ui.victory.visible = true
		data.gold += (randi()%10 +1 +data.lvl) *10
		ui.victory.get_node("Gold").text = "Gold : " + str(data.gold)
		music.play_crab()

func start_enemy_turn():
	enemy.attack()
	yield(self , "done")
	if player.hp > 0:
		yield($Enemy/AnimatedSprite , "animation_finished")
		start_player_turn()
	else:
		yield($Enemy/AnimatedSprite , "animation_finished")
		ui.defeat.get_node("Score").text = "Score : " + str(data.lvl)
		ui.defeat.visible = true
		music.play_astro()

func start_player_turn():
	$UI/Actions/Magic.disabled = player.mp < data.spell["cost"]
	ui.show()

func _on_Enemy_attack():
	print(round(enemy.attack*(1-data.def_boost)))
	player.set_hp(player.hp - max(0, max(1, enemy.attack - player.def) - round(enemy.attack*(data.def_boost))))
	player.def /= 2
	enemy.weaken /= 2
	ui.get_node("Effects/Weak").visible = enemy.weaken > 0
	ui.get_node("Effects2/Shield").visible = player.def > 0
	emit_signal("done")



func _on_damage(multiplier):
	enemy.set_hp(enemy.hp - player.mgc * multiplier)
	enemy.hurt()

func _on_burn(multiplier):
	enemy.effects["burn"] += player.mgc * multiplier
	enemy.burn += player.mgc * multiplier

func _on_poison(multiplier):
	enemy.effects["poison"] += 1 * multiplier
	enemy.poison += 1 * multiplier
	enemy.count = player.mgc

func _on_stun(multiplier):
	enemy.stun = multiplier

func _on_heal(multiplier):
	player.set_hp(player.hp + player.mgc * multiplier)

func _on_rage(multiplier):
	player.rage += player.mgc * multiplier

func _on_weaken(multiplier):
	enemy.weaken += player.mgc * multiplier

func _on_regen(multiplier):
	player.regen += player.mgc * multiplier

func _on_selfdamage(multiplier):
	player.set_hp(player.hp - player.mgc * multiplier)

func _on_freeze(multiplier):
	enemy.frozen += player.mgc * multiplier
	print(enemy.frozen)
