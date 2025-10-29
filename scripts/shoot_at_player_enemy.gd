extends Node2D

var type = "ENEMY"
var bullet_scene = load("res://scenes/aim_at_player_bullet.tscn")
var enemyhealth = 10
var max_health = 10
@export var movement_speed = 40

@onready var player = get_parent().get_parent().get_node("Player")
# Called when the node enters the scene tree for the first time.
func _ready():
	var tween = get_tree().create_tween()
	var target = Vector2(self.position.x, self.position.y + 200 )
	tween.tween_property(self,"position", target, 1).set_trans(tween.TRANS_QUINT)
	$enemyhealthbar.max_value = max_health
	set_enemy_health_bar()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	
	position.y += movement_speed * delta
	set_enemy_health_bar()
	if (enemyhealth == 0):
		queue_free()

func spawn_bullets():
	var a1 = bullet_scene.instantiate()
	a1.position = self.position
	a1.dir = Vector2(player.position.x - self.position.x, player.position.y - self.position.y ).normalized()
	
	get_parent().add_child(a1)
func timeout():
	spawn_bullets()


func screen_entered():
	$Timer.set_wait_time(.5)
	$Timer.start()
	
	
func screen_exited():
	queue_free() # Replace with function body.

func set_enemy_health_bar() -> void:
	$enemyhealthbar.value = enemyhealth
