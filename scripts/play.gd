extends Node2D

const FISH_NODE = preload("res://scenes/fish.tscn")
const ROCK_NODE = preload("res://scenes/rock.tscn")

var cooldown : int = 0
var timer : float = 0
var spawn_rate : float = 0.5
var speed : float = 1
var score : int = 0
var living : bool = true

func _process(delta: float) -> void:
	if living:
		timer += delta
		if timer >= spawn_rate:
			if randi_range(0,6) == 0:
				if randi_range(0,1) == 0:
					$fishs.add_child(FISH_NODE.instantiate())
				else:
					$rocks.add_child(ROCK_NODE.instantiate())
				if spawn_rate > 0.3:
					spawn_rate /= 1.2
				elif speed < 2:
					speed += 0.05
			timer = 0
	
	else:
		$score.position.y = get_viewport_rect().size.y*0.3
		$score.add_theme_font_size_override("font_size", 256)
