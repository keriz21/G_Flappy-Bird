extends CharacterBody2D


@onready var bird_color = $bird_color
@onready var wing = $wing


@export var  gravity = 980
var state = StateGlobal.state
func _ready() -> void:
	randomize()
	var angka = randi() % 3
	
	match angka:
		0: bird_color.play("Blue")
		1: bird_color.play("Red")
		2: bird_color.play("Yellow")
	pass

func _physics_process(delta: float) -> void:
	state = StateGlobal.state
	match state:
		StateGlobal.State.PLAY:_state_play(delta)
		StateGlobal.State.START:_state_start()
		StateGlobal.State.DEATH:_state_death(delta)
	pass
	
func _state_play(delta):
	if not is_on_floor():
		velocity.y += gravity * delta
		rotation = lerp(rotation, clamp(velocity.y / 500.0, -0.5, 1.0), 0.1)
		
	if is_on_floor():
		StateGlobal.state = StateGlobal.State.DEATH
	
	if Input.is_action_just_pressed("ui_accept"):
		wing.play()
		velocity.y = -250 
		
	move_and_slide()
	#print("hello world burung")
	# rotasi burung berdasarkan velocity
	if is_on_floor():
		print("kena lantai")
	 #-0.5 rad ≈ -28° (miring ke atas), 1.0 rad ≈ 57° (miring ke bawah)
	pass
	
func _state_start():
	pass
	
func _state_death(delta):
	set_collision_mask_value(3,false)
	bird_color.stop()
	if not is_on_floor():
		print("yeyyy")
		velocity.y += gravity * delta
		rotation = lerp(rotation, clamp(velocity.y / 500.0, -0.5, 1.0), 0.1)
		pass
	move_and_slide()
	pass
