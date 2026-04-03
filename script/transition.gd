extends CanvasLayer


func _ready() -> void:
	$AnimationPlayer.play("fade_in")

func change_scene(scene):
	get_tree().paused = true
	$AnimationPlayer.play("fade_out")
	await $AnimationPlayer.animation_finished
	get_tree().change_scene_to_file(scene)
	$AnimationPlayer.play("fade_in")
	await $AnimationPlayer.animation_finished
	get_tree().paused = false
