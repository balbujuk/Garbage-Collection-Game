extends Area2D

@export_file("*.tscn") var next_level

func _on_area_entered(area: Area2D) -> void:
	if area:
		Transition.change_scene(next_level)
