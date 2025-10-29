#extends Node2D
#@onready var player = get_parent().get_parent().get_node("Player")
#var dir = Vector2(1, 0)
#var a = 0
## Called when the node enters the scene tree for the first time.
#func _ready():
	#pass # Replace with function body.
#
#
## Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(_delta):
	#self.position += dir.rotated(self.rotation)
	#if ($RayCast2D.is_colliding()):
		#var collid = $RayCast2D.get_collider().get_parent()
		#if (collid.type == "PLAYER"):
			#position += Vector2(2000,2000)
			#collid.temphealth -= 1
#
#
#func screen_exited():
	#queue_free() # Replace with function body.


#ai ver 
#
#extends Node2D
#
#@onready var player = get_parent().get_parent().get_node("Player")
#var dir = Vector2(1, 0)
#var a = 0
#var mutex: Mutex
#
## Called when the node enters the scene tree for the first time.
#func _ready():
	#mutex = Mutex.new()
#
## Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(_delta):
	#self.position += dir.rotated(self.rotation)
	#if ($RayCast2D.is_colliding()):
		#var collid = $RayCast2D.get_collider().get_parent()
		#if collid != null:
			#mutex.lock()
			#if collid.has_method("get_parent") and collid.get_parent().has_method("temphealth"):
				#if collid.get_parent().type == "PLAYER":
					#position += Vector2(2000, 2000)
					#collid.get_parent().temphealth -= 1
			#mutex.unlock()
#
#func screen_exited():
	#queue_free()

#same as aim at player bullet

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
	self.position += dir.rotated(self.rotation).normalized() * delta * bullet_speed
	if ($RayCast2D.is_colliding()):
		var collid = $RayCast2D.get_collider().get_parent()
		if (collid != null and collid.type == "PLAYER"):
			position += Vector2(2000,2000)
			collid.temphealth -= 1
	




func screen_exited():
	queue_free() # Replace with function body.
