extends Node2D
var wait_time = 5
var enemy_scene = load("res://scenes/shoot_at_player_enemy.tscn")
var spin_enemy_scene = load("res://scenes/enemy.tscn")
var start_time = 0
var now_time = 0
var elapsed_time = 0
var a = 0
# Called when the node enters the scene tree for the first time.
func _ready():
	$Timer.set_wait_time(5)
	$Timer.start()
	start_time = Time.get_unix_time_from_system() #captures the initial unix time


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	now_time = Time.get_unix_time_from_system()
	elapsed_time = now_time - start_time


func timeout():
	var enemy = enemy_scene.instantiate()
	var spin_enemy = spin_enemy_scene.instantiate()
	randomize()
	enemy.position.x = randi_range(0, 1000)
	enemy.position.y = -75
	
	spin_enemy.position.x = 576
	spin_enemy.position.y = -75
	
	add_child(enemy)
	
	if (elapsed_time > 20 ):
		add_child(spin_enemy)
		

