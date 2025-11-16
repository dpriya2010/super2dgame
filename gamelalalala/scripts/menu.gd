extends VBoxContainer

const MAIN = preload("res://scene/main.tscn")

func _on_button_pressed():
	get_tree().change_scene_to_packed(MAIN)

func _on_button_3_pressed():
	get_tree().quit()
