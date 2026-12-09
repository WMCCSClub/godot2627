extends Control

@export var menu_screen: VBoxContainer

func _ready():
	visible = false


func _unhandled_input(event: InputEvent):
	if not owner.is_multiplayer_authority():
		print("har")
		return
	if event.is_action_pressed("Open Setting Menu"):
		toggle_visibility()

func toggle_visibility():
	visible = not visible
	
