extends Node2D

var dir = Vector2(0, 1)

@export var bullet_speed = 2000
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	self.position -= dir * delta * bullet_speed
	if ($RayCast2D.is_colliding()):
		var collid = $RayCast2D.get_collider().get_parent()
		if (collid.type == "ENEMY"):
			position += Vector2(2000,2000)
			collid.enemyhealth -= 1
			



func _on_visible_on_screen_enabler_2d_screen_exited():
	pass # Replace with function body.


func screen_exited():
	get_parent().remove_child(self)
	queue_free()
