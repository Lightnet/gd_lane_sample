extends Node3D

const DUMMY_ENEMY = preload("res://prefabs/dummy_enemy.tscn")
#@onready var marker_3d: Marker3D = $Marker3D
@export var spawns:Array[Node3D]
@onready var area_3d: Area3D = $Area3D
# delta: 0.01666666666667
@export var body_count:int = 14

var time: float = 0
var time_max: float = 0.05  # Minimum interval between spawn checks
var fixed_time_max: float = 0.4  # Minimum interval between spawn checks
var last_empty_time: float = -1  # Tracks when area was last empty
var spawn_delay: float = 0.016  # Delay in seconds before spawning after area is empty

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	spawn_check_collision(delta)
	
func spawn_check_collision(delta: float):
	#print("delta: ", delta)
	time += delta
	var bodies = area_3d.get_overlapping_bodies()

	# Spawn only if area is empty, time exceeds time_max, and enough delay has passed
	if len(bodies) <= 5 and time > time_max:
		time = 0  # Reset timer
		last_empty_time = -1  # Reset empty time
		for spawn in spawns:
			if spawn:
				var dummy = DUMMY_ENEMY.instantiate()
				dummy.transform = spawn.global_transform
				get_tree().current_scene.add_child(dummy)
				#dummy.global_transform = spawn.global_transform
	pass
