extends Node2D

const FISH_NODE = preload("res://scenes/fish.tscn")
const ROCK_NODE = preload("res://scenes/rock.tscn")

var cooldown : int = 0
var timer : float = 0
var spawn_rate : float = 0.4
var speed : float = 1
var score : int = 0
var living : bool = true

func _process(delta: float) -> void:
	if living:
		timer += delta
		if timer >= spawn_rate:
			if randi_range(0,6) == 0:
				if randi_range(0,4) == 0:
					$rocks.add_child(ROCK_NODE.instantiate())
				else:
					$fishs.add_child(FISH_NODE.instantiate())
				if spawn_rate > 0.2:
					spawn_rate /= 1.2
				elif speed < 2:
					speed += 0.05
			timer = 0
