extends CharacterBody2D

@export var move_speed : float = 100
@export var ground_layer : TileMapLayer
@export var encounter_rate : float = 0.1 #10% encounter chance
@export var monsters : Array[EnemyData]
@export var max_health : int = 100

var distance_traveled : float = 0.0
var current_health : int

const ENCOUNTER_THRESHOLD : float = 50.0 #checks every 50 pixels

func _ready():
	#initialize health when game starts
	current_health = max_health

func _physics_process(delta: float) -> void:
	var input_direction = Input.get_vector("move_left", "move_right", "move_up", "move_down",)
	velocity = input_direction * move_speed
	
	move_and_slide()
	
	#1. track distance
	if velocity.length() > 0:
		distance_traveled += velocity.length() * delta
		
		if distance_traveled > ENCOUNTER_THRESHOLD:
			distance_traveled = 0.0
			check_for_encounter()
			
func check_for_encounter():
	# get the tile were standing on
	#if tile position transforms couldd break (idk check guide if ever an issue)
	var map_pos = ground_layer.local_to_map(global_position)
	var tile_data = ground_layer.get_cell_tile_data(map_pos)
	
	# check monster triggers
	if tile_data.get_custom_data("is_encounter_zone"):
		print("stepped on monster stones")
		
		# roll the dice
		if randf() < encounter_rate:
			print("battle started")
			# pick a random monster
			var random_monster = monsters.pick_random()
			print("a wild " + random_monster.name + "appears!")
			SignalBus.encounter_started.emit(random_monster)
