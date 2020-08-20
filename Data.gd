extends Node2D

var lvl = 0
var gold = 13000
var hp_rate = 1
var atk_rate = 5
const speed_name = ["Slow" , "Medium" , "Fast"]
const speed = [.6 , .3 , 0]
var time = .3
var i = 1

var id = "lmao"
var hp = 5
var mp = 5
var atk = 1
var def = 3
var mgc = 3

var atk_boost = 0
var def_boost = 0
var hp_regen_boost = 0
var mp_regen_boost = 0

const damageInfo = ""
const selfdamageInfo = ""
const healInfo = ""
const burnInfo = "\nBurn : Target loses (burn) hp each turn\nBurn /2 each turn\nBurn can be stacked\n"
const poisonInfo = "\nPoison : Target loses (poison) hp each turn\nPoison wears off after X turns\nPoison can be stacked\n"
const stunInfo = "\nStun : Target loses turn while stun is above 0\nStun -1 each turn\n"
const rageInfo = "\nRage : Deal extra (rage) damage\nRage /2 each turn\nRage can be stacked\n"
const weakenInfo = "\nWeakness : Target deal (weakness) less damage\nWeakness /2 each turn\nWeakness can be stacked\n"
const regenInfo = "\nRegeneration : Player restores (regeneration) HP each turn\nRegeneration /2 each turn\nRegeneration can be stacked\n"
const freezeInfo = "\nFreeze : Target loses turn while freeze is above 0\nFreeze /2 each turn\nFreeze can be stacked\n"



var atk_effect = {
	"effect" : [],
	"multiplier" : 0
}

var spell = {
	"name" : "Fire",
	"effect" : ["burn"],
	"burn_multiplier" : 1,
	"cost" : 5,
	"info" : "Apply X burn"
}

const Fire = {
	"name" : "Fire",
	"effect" : ["burn"],
	"burn_multiplier" : 1,
	"cost" : 5,
	"info" : "Apply X burn"
}

const Poison = {
	"name" : "Poison",
	"effect" : ["damage","poison"],
	"damage_multiplier" : 0.3,
	"poison_multiplier" : 1,
	"cost" : 6,
	"info" : "Deal X/3 damage\nApply 1 poison"
}

const Stun = {
	"name" : "Stun",
	"effect" : ["damage","stun"],
	"damage_multiplier" : 1,
	"stun_multiplier" : 1,
	"cost" : 5,
	"info" : "Deal X damage\nApply 1 stun"
}

const Rage = {
	"name" : "Rage",
	"effect" : ["rage"],
	"rage_multiplier" : 1,
	"cost" : 6,
	"info" : "Gain X rage"
}


const Heal = {
	"name" : "Heal",
	"effect" : ["heal"],
	"heal_multiplier" : 1,
	"cost" : 5,
	"info" : "Restore X HP"
}

const Weaken = {
	"name" : "Weaken",
	"effect" : ["weaken"],
	"weaken_multiplier" : 1,
	"cost" : 5,
	"info" : "Apply X weakness"
}

const Regen = {
	"name" : "Regen",
	"effect" : ["regen"],
	"regen_multiplier" : 1,
	"cost" : 7,
	"info" : "Gain X regeneration"
}

const Thunder = {
	"name" : "Thunder",
	"effect" : ["damage","stun"],
	"damage_multiplier" : 2,
	"stun_multiplier" : 2,
	"cost" : 10,
	"info" : "Deal X damage\nApply X stun"
}

const Explosion = {
	"name" : "Explosion",
	"effect" : ["damage","selfdamage"],
	"damage_multiplier" : 4,
	"selfdamage_multiplier" : 1,
	"cost" : 13,
	"info" : "Deal X x 4 damage\nTake X damage"
}

const Infinity = {
	"name" : "Infinity",
	"effect" : ["damage","burn","poison","stun","rage","weaken","heal","regen"],
	"damage_multiplier" : 1,
	"burn_multiplier" : 1,
	"poison_multiplier" : 1,
	"stun_multiplier" : 1,
	"rage_multiplier" : 1,
	"weaken_multiplier" : 1,
	"heal_multiplier" : 1,
	"regen_multiplier" : 1,
	"cost" : 6,
	"info" : "Infinite power"
}

const Vampire = {
	"name" : "Vampire",
	"effect" : ["damage","heal"],
	"damage_multiplier" : 1,
	"heal_multiplier" : 1,
	"cost" : 8,
	"info" : "Deal X damage\nRestore X HP"
}

const Toxin = {
	"name" : "Toxin",
	"effect" : ["poison"],
	"poison_multiplier" : 3,
	"cost" : 8,
	"info" : "Apply 3 poison"
}

const Freeze = {
	"name" : "Freeze",
	"effect" : ["freeze"],
	"freeze_multiplier" : 1,
	"cost" : 8,
	"info" : "Apply X freeze"
}



func change_spell(name):
	spell = get(name)

func reset():
	lvl = 0
	id = ""
	hp = 5
	mp = 5
	atk = 1
	def = 3
	mgc = 3
	hp_rate = 1
	atk_rate = 5
