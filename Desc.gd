extends Label

onready var data = get_node("/root/Data")
onready var battle = get_node("/root/Battle")
onready var enemy = get_node("/root/Battle/Enemy")
onready var player = get_node("/root/Battle/Player")

func _ready():
	text = "Enemy : " + str(enemy.hp) + " HP\nPlayer : " + str(player.hp) + "/" + str(data.hp) + " HP\n       " + str(player.mp) + "/" + str(data.mp) + " MP"
	
func _on_Attack_mouse_entered():
	text = "Deal " + str(data.atk) + " damage\n+" + str(data.mp/5) +" MP"

func _on_Defend_mouse_entered():
	text = "Dmg taken -" + str(data.def) + "\nMin dmg taken : 1\n+" + str(data.mp/2) + " MP"

func _on_Magic_mouse_entered():
	text = data.spell["info"].replace("X",player.mgc) + "\n" + "- " + str(data.spell["cost"]) + " MP"

func _on_Profile_mouse_entered():
	text = "Profile"

func _on_Button_mouse_exited():
	_ready()

func _on_Settings_mouse_entered():
	text = "Settings"

func _on_Pause_mouse_entered():
	text = "Pause"

func _on_Effect_mouse_entered(node, effect, count):
	text = "x" + str(get_node("/root/Battle/"+node).get(effect)) + " " + effect
	if count == true:
		text = text.insert(text.length(), "\n" +str(get_node("/root/Battle/"+node).count) +" turn(s) left")

func _on_Boosts_mouse_entered(change, boost, info):
	text = "Boost: " + change + str(data.get(boost)*100) + "% " + info
