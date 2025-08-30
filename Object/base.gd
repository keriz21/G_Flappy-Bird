extends ParallaxLayer

@export var scroll_speed : Vector2 = Vector2(20,0)

func _physics_process(delta: float) -> void:
	var state = StateGlobal.state
	
	match state:
		StateGlobal.State.DEATH: _state_death()
		_:_state_game(delta)

func _state_game(delta):
	motion_offset += scroll_speed * delta
	
func _state_death():
	pass
