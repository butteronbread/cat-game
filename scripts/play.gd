extends Node2D

const FISH_NODE = preload("res://scenes/fish.tscn")
var cooldown : int = 0
var timer : float = 0
var spawn_rate : float = 0.5
var speed : float = 1

func _process(delta: float) -> void:
	timer += delta
	if timer >= spawn_rate:
		if randi_range(0,6) == 0:
			$fishs.add_child(FISH_NODE.instantiate())
			if spawn_rate > 0.3:
				spawn_rate /= 1.2
			elif speed < 2:
				speed += 0.05
		timer = 0
