extends CanvasLayer

#Variables
@export_range(15,900) var LevelSeconds = 90;
@onready var label: Label = $Label
@onready var timer: Timer = $Label/Timer



#func hearts(num):
	#$Label2.text = "hearts: " + str(num)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Label/Timer.wait_time = LevelSeconds;
	timer.start()


# Called every frame. 'delta' is the elapsed time since the previous frame.

func time_left_to_live():
	var time_left = timer.time_left
	var minute = floor(time_left / 60)
	var second = int(time_left) % 60
	return [minute, second]
func _process(_delta: float) -> void:
	label.text = "%02d:%02d" % time_left_to_live()
	

func HeartsLabel(num1,num):
	if num == 1:
		$lblHeart.text  = str(num1)
	else:
		$lblHeart2.text  = str(num1)
		


func _on_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://senecs/main_menu.tscn")
