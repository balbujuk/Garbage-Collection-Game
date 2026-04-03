extends Area2D

@export var isFall: bool
@onready var player = get_node("../TileMap/player").position

func _on_area_entered(area: Area2D) -> void:
	if area.name == "PlayerArea":
		area.get_parent().Damage()
		if isFall:
			area.get_parent().position = player
