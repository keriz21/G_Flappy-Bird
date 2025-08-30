extends Node2D

@onready var bg_color = $Bg_Color
@onready var d_masuk = $D_Masuk
@onready var spawn_position = $Marker2D
@onready var obstacle = $Obstacle
@onready var score = $UI/Score
@onready var score_v = $CanvasLayer/Control/score_Value
@onready var animasi = $AnimationPlayer



var angka
var pipa = 0
var is_just_death = true
var is_just_play = true
var is_just_start = true
var is_start = false
#@export var pipe : PackedScenev
var pipe_scene = preload("res://Object/obstacle.tscn")

func _ready() -> void:
	randomize()
	angka = randi() % 2
	print(angka)
	#animasi.play("scene_enter")
	
	StateGlobal.state = StateGlobal.State.START
	StateGlobal.score = 0
	score.text = str(StateGlobal.score)
	score_v.text = str(StateGlobal.score)
	
	if angka == 1:
		bg_color.play("Day")
		
	else:
		bg_color.play("Night")
		pass
	
	#obstacle.warna_pipe(angka)
	var instance = pipe_scene.instantiate()
	instance.position = spawn_position.position
	add_child(instance)
	if is_just_start:
		is_just_start = false
		animasi.play("msg_init")
		is_start = true
		await animasi.animation_finished

func _process(delta: float) -> void:
	score.text = str(StateGlobal.score)
	score_v.text = str(StateGlobal.score)
	var state = StateGlobal.state
	
	match state:
		StateGlobal.State.START: _state_start()
		StateGlobal.State.PLAY: _state_play()
		StateGlobal.State.DEATH: _state_death()


func _state_start():
	
	
	pass
	
func _state_play():
	if is_just_play:
		animasi.play("msg_start")
		is_just_play = false
	pass

func _state_death():
	if is_just_death:
		animasi.play("death")
		is_just_death = false
		$Hit.play()
		pass
	pass

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("ui_accept") and StateGlobal.state == StateGlobal.State.START and is_start:
		#print("helloo dan gamem dimulai")
		StateGlobal.state = StateGlobal.State.PLAY
	if Input.is_action_just_pressed("ui_cancel") and StateGlobal.state == StateGlobal.State.PLAY:
		StateGlobal.state = StateGlobal.State.DEATH
	pass

func _on_d_masuk_area_entered(area: Area2D) -> void:
	#print("posisi area")
	#node_area = area.get_parent()
	print("summon me please!")
	var node_area = area.get_parent()
	if not node_area.is_spawn:
		return
	node_area.is_spawn = false
	#print("ini node parent area", node_area)
	
	var x_pos = spawn_position.position.x
	var y_pos = y_position(area.global_position.y)
	var instance = pipe_scene.instantiate()
	instance.position = Vector2(x_pos,y_pos)
	#instance.warna_pipe(angka)
	pipa += 1
	print("jumlah pipa", pipa)
	add_child(instance)
	#print("ada pipe masuk")
	pass # Replace with function body.

func y_position(y_pos):
	var angka_random = randi_range(-128,128)
	var posisi_y = y_pos + angka_random
	var new_y = clamp(posisi_y,72,320)
	
	return new_y
	pass


func _on_button_pressed() -> void:
	if StateGlobal.state == StateGlobal.State.DEATH:
		print("button terpencet")
		animasi.play("scene_exit")
		await animasi.animation_finished
		get_tree().reload_current_scene()
	pass # Replace with function body.
