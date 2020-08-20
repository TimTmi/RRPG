extends Node2D
 

func _ready():
# warning-ignore:standalone_expression
	preload("res://Name.tscn")
# warning-ignore:standalone_expression
	preload("res://Stats.tscn")
# warning-ignore:standalone_expression
	preload("res://Battle.tscn")
# warning-ignore:standalone_expression
	randomize()
# warning-ignore:return_value_discarded
	get_tree().change_scene("res://Menu.tscn")
