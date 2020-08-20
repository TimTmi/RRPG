extends Node2D

onready var battle = get_node("/root/Battle")
onready var ui = get_node("/root/Battle/UI")
onready var data = get_node("/root/Data")
onready var sprite = $AnimatedSprite
onready var animation = $AnimatedSprite/AnimationPlayer
onready var player = get_node("/root/Battle/Player")
onready var music = get_node("/root/Music")
onready var sfx = get_node("/root/SFX")
onready var max_hp = 5 + data.hp_rate * data.lvl
onready var hp = max_hp setget set_hp
onready var attack = 1 + data.lvl / data.atk_rate
var effects = {
	"regen" : 0,
	"burn" : 0,
	"poison" : 0,
}
var regen = 0
var burn = 0
var poison = 0
var stun = 0
var weaken = 0
var frozen = 0
var count = 0
var enemy = ["Bat"]

signal attack
signal hp_change
signal done
# warning-ignore:unused_signal
signal executed_effects

# warning-ignore:unused_signal
signal regen
# warning-ignore:unused_signal
signal burn
# warning-ignore:unused_signal
signal poison

func _ready():
	if data.lvl > 0 and data.lvl % 5 == 0:
		music.play_battle()
		effects["regen"] = max_hp/10
		regen = effects["regen"]
		print("regen")
	sprite.play(enemy[randi()%enemy.size()])

func set_hp(new_hp):
	hp = min(new_hp,max_hp)
	emit_signal("hp_change",hp,max_hp)

func handle_effects():
	for i in effects:
		if effects[i] > 0:
			emit_signal(i, effects[i])
			yield(self,"done")
			yield(get_tree().create_timer(data.time) , "timeout")
	call_deferred("emit_signal","executed_effects")

func hurt():
	sfx.play_hit()
	animation.play("Hurt")
	frozen /= 2
	yield(animation,"animation_finished")
	if hp <= 0:
		_die()

func _die():
	yield(get_tree().create_timer(data.time), "timeout")
	sprite.playing = false
	animation.play("Death")
	yield(animation,"animation_finished")
	visible = false

# warning-ignore:function_conflicts_variable
func attack():
	animation.play("Attack")
	yield(animation,"animation_finished")
	sfx.play_hit()
	emit_signal("attack")
	animation.play("Repos")



func _on_regen(value):
	set_hp(hp + value)
	print(effects["regen"])
	ui.get_node("Effects/Regen").visible = true
	call_deferred("emit_signal","done")

func _on_burn(value):
	set_hp(hp - value)
	hurt()
	effects["burn"] /= 2
	ui.get_node("Effects/Burn").visible = effects["burn"] > 0
	yield($AnimatedSprite/AnimationPlayer,"animation_finished")
	emit_signal("done")

func _on_poison(value):
	set_hp(hp - value)
	hurt()
	count -= 1
	if count <= 0:
		effects["poison"] = 0
	ui.get_node("Effects/Poison").visible = effects["poison"] > 0
	yield($AnimatedSprite/AnimationPlayer,"animation_finished")
	emit_signal("done")
