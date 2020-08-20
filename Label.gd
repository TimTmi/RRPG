extends Label

onready var data = get_node("/root/Data")

func _ready():
	text = data.id + "\nLevel " + str(data.lvl)
