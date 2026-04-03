extends CanvasLayer


@onready var label: Label = $Label
@onready var timer: Timer = $Label/Timer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer.start()


# Called every frame. 'delta' is the elapsed time since the previous frame.

func time_left_to_live():
	var time_left = timer.time_left
	var minute = floor(time_left / 60)
	var second = int(time_left) % 60
	return [minute, second]
func _process(delta: float) -> void:
	label.text = "%02d:%02d" % time_left_to_live()
func HeartsLabel(num):
	$lblHeart.text  = "Hearts : " + str(num);
