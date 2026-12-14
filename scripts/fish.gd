extends CharacterBody2D

signal finish_eat

var screen_size : Vector2i
var laneW : float
var speed : float
var lane : int
var eaten : bool = false

func _ready() -> void:
	screen_size = get_viewport_rect().size
	laneW = screen_size.x/3.0
	lane = randi_range(0, 2)
	position.x = (lane + 0.5) * laneW
	
	speed = $"../..".speed

func _process(delta: float) -> void:
	if $"../..".living:
		position.y += screen_size.y*0.7 * delta * speed
		
		if position.y > screen_size.y:
			queue_free()
		
		if eaten:
			if position.y >= screen_size.y*0.8:
				queue_free()
				finish_eat.emit()
	else:
		$AnimatedSprite2D.pause()
