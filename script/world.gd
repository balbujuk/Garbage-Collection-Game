extends Node2D

func _physics_process(_delta: float) -> void:
	$score/Label.text = str(Global.score)
