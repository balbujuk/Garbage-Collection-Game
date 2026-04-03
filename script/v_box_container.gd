extends VBoxContainer


func _on_button_pressed() -> void:
	Transition.change_scene("res://senecs/world.tscn")


func _on_options_pressed() -> void:
	$"../how to play".show()


func _on_exit_pressed() -> void:
	get_tree().quit()

func _on_back_pressed() -> void:
	$"../how to play".hide()
