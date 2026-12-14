extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body.get_parent().name == "fishs":
		get_node("../animated").play("eat")
	if body.get_parent().name == "rocks":
		get_node("../animated").play("die")
