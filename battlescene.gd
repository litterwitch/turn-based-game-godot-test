extends Control

# check scene tree, names must match (idfk just copying over what are apparently important comments from the guide)
# main layout -> battlearea (hbox) -> enemyside (centercontainer) -> texturerect
@onready var enemy_texture = $mainlayout/battlearea/enemyside/TextureRect
@onready var text_label: Label = $mainlayout/PanelContainer/Label

func initialize(enemy_data: EnemyData):
	enemy_texture.texture = enemy_data.texture
	text_label.text = "a wild " + enemy_data.name + " appeared!"


func _on_runbutton_pressed() -> void: 
	#1 unpause
	get_tree().paused = false
	#2 destroy battle scene
	queue_free()
	# pause function that begins upon random encounter stays for battle, must fix
	# fix is in inspectpr for battlescene scene change process -> mode to always
