extends Control

func _ready() -> void:
	if GlobalFunc.load_var("high_score") == null:
		GlobalFunc.save_var("high_score", 0)
	$high_score.text = "*high score: " + str(GlobalFunc.load_var("high_score"))+"*"

func _on_button_mouse_entered() -> void:
	$high_score.visible = true

func _on_button_mouse_exited() -> void:
	$high_score.visible = false
