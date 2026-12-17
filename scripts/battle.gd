extends Node2D

@export var battle_scene : PackedScene
#make sure below matches or wont work whatever tf is going on check video part 3 like 23 mins in if an issue
@onready var ui_layer = $uilayer
@onready var player = $player
func _ready():
	SignalBus.encounter_started.connect(start_battle)

func start_battle(enemy_data):
	#pause game
	get_tree().paused = true
	#create battle scene
	var battle_instance = battle_scene.instantiate()
	#add to screen inside canvaslayer
	ui_layer.add_child(battle_instance)
	#pass enemy and player data to battle scene
	battle_instance.initialize(enemy_data, player)
