extends Area2D

var screen_size : Vector2i
var laneW : float
var lane : int = 1
var move : Dictionary = {}

func _ready() -> void:
	screen_size = get_viewport_rect().size
	laneW = screen_size.x/3.0
	position = Vector2(screen_size.x/2.0, screen_size.y*0.8)

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and !$"..".living:
		if event.button_index == MOUSE_BUTTON_LEFT:
			get_tree().change_scene_to_file("res://scenes/menu.tscn")

func _process(delta: float) -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		if $"..".living:
			var click_pos : Vector2i = get_global_mouse_position()
			var clicked_lane : int = get_lane(click_pos)
			
			if clicked_lane != -1 and (clicked_lane + 1 == lane or clicked_lane -1 == lane):
				move = {"lane": lane, "clicked_lane": clicked_lane, "velocity": 1, "progress": 0}
				lane = -2
	
	if move != {}:
		position.x += (move["clicked_lane"] - move["lane"])*laneW*delta*2 * move["velocity"]
		
		move["progress"] = abs((position.x - (move["lane"]+0.5)*laneW)/laneW)
		
		if move["progress"] < 0.5:
			move["velocity"] *= 1.2
		else:
			move["velocity"] /= 1.2
		
		if move["clicked_lane"] > move["lane"] and position.x >= laneW*(move["clicked_lane"]+0.5)\
		or move["clicked_lane"] < move["lane"] and position.x <= laneW*(move["clicked_lane"]+0.5):
			position.x = laneW*(move["clicked_lane"]+0.5)
			lane = move["clicked_lane"]
			move = {}

func get_lane(click_pos : Vector2i) -> int:
	for i in range(1,4):
		if click_pos.x < laneW*i:
			return i-1
	return -1

func _on_body_entered(body: Node2D) -> void:
	if body.get_parent().name == "fishs":
		body.eaten = true
		await body.finish_eat
		$"..".score += 1
		$"../score".text = str($"..".score)
		$animated.play("idle")
		
	if body.get_parent().name == "rocks":
		body.dead = true
		await body.finish_die
		$animated.play("die")
		$"..".living = false
		$"../score".position.y = get_viewport_rect().size.y*0.3
		$"../score".add_theme_font_size_override("font_size", 256)
		if $"..".score > GlobalFunc.load_var("high_score"):
			GlobalFunc.save_var("high_score", $"..".score)
			$"../high_score".visible = true
		$"../hint".visible = true
