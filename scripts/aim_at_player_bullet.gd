extends Node2D
var start_time = 0
var now_time = 0
var elapsed_time = 0
var dir = Vector2(1, 0)
@onready var player = get_parent().get_parent().get_node("Player")
@export var bullet_speed = 300
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	self.position += dir * delta * bullet_speed
	if ($RayCast2D.is_colliding()):
		var collid = $RayCast2D.get_collider().get_parent()
		if (collid.type == "PLAYER"):
			position += Vector2(2000,2000)
			collid.temphealth -= 1
	




func screen_exited():
	queue_free() # Replace with function body.
