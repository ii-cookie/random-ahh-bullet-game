extends Node2D

var type = "PLAYER"
var health_regen = .2
var temphealth = 5
var max_health = 10

var p_bullet = load("res://scenes/p_bullet.tscn")
# Called when the node enters the scene tree for the first time.
func _ready():
	$Timer.set_wait_time(1)
	$Timer.start()# Replace with function body.
	$healthbar.max_value = max_health
	set_health_bar()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	self.position = get_global_mouse_position()
	set_health_bar()
	
	if (Input.is_action_just_pressed("shoot")):
		var b = p_bullet.instantiate()
		get_parent().add_child(b)
		b.position = self.position
	if (temphealth <= 0 ):
		self.visible = false
		


func timeout():
	if (temphealth < max_health ):
		temphealth += health_regen

func set_health_bar() -> void:
	$healthbar.value = temphealth
