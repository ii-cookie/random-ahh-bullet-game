extends Node2D
var type = "ENEMY"
var max_health = 5
var enemyhealth = 5
var bullet_scene = load("res://scenes/bullet.tscn")



# Called when the node enters the scene tree for the first time.
func _ready():
	var tween = get_tree().create_tween()
	var target = Vector2(self.position.x, self.position.y + 200 )
	tween.tween_property(self,"position", target, 1).set_trans(tween.TRANS_QUINT)
	$spinenemyhealthbar.max_value = max_health
	$spinenemyhealthbar.rotation = self.rotation
	set_enemy_health_bar()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	rotate(2*delta)
	set_enemy_health_bar()
	if (enemyhealth == 0):
		queue_free()
	
	
	
	
func spawn_bullets():
	var b1 = bullet_scene.instantiate()
	b1.position = self.position
	b1.rotation = self.rotation
	b1.dir = Vector2(1,0)
	
	var b2 = bullet_scene.instantiate()
	b2.position = self.position
	b2.rotation = self.rotation
	b2.dir = Vector2(0,1)
	
	var b3 = bullet_scene.instantiate()
	b3.position = self.position
	b3.rotation = self.rotation
	b3.dir = Vector2(-1,0)
	
	var b4 = bullet_scene.instantiate()
	b4.position = self.position
	b4.rotation = self.rotation
	b4.dir = Vector2(0,-1)
	
	get_parent().add_child(b1)
	get_parent().add_child(b2)
	get_parent().add_child(b3)
	get_parent().add_child(b4)


func set_enemy_health_bar() -> void:
	$spinenemyhealthbar.value = enemyhealth


func timeout():
	spawn_bullets()


func screen_entered():
	$Timer.set_wait_time(.2)
	$Timer.start()


func screen_exited():
	queue_free()
