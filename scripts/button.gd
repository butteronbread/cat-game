extends TextureButton

@export var destination: String = ""
@export var button_name: String = ""

func _ready() -> void:
	if button_name != "":
		if button_name[-1] == "/":
			button_name += name
		texture_normal = load("res://assets/" + button_name + ".png")
		
func _on_pressed() -> void:
	if destination != "":
		get_tree().change_scene_to_file("res://scenes/" + destination + ".tscn")

func change_img(img : String = button_name) -> void:
	texture_normal = load("res://assets/" + img + ".png")
