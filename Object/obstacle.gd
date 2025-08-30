extends Node2D

@export var speed = 0

@onready var pipa_atas = $"Pipa Atas/Pipa_atas"
@onready var pipa_bawah = $"Pipa bawah/Pipa_bawah"
var is_touch = true
var is_spawn = true

func _ready() -> void:
	warna_pipe(0)

func _physics_process(delta: float) -> void:
	var state = StateGlobal.state
	match state:
		StateGlobal.State.PLAY: _state_play(delta)
		StateGlobal.State.START: _state_idle()

func _state_play(delta):
	position.x += speed * delta

func _state_idle():
	pass

func warna_pipe(angka:int):
	if angka == 1:
		pipa_atas.play("Hijau")
		pipa_bawah.play("Hijau")
	else:
		pipa_atas.play("Merah")
		pipa_bawah.play("Merah")
		pass

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
	#print("pipa sudah dihapus")
	pass # Replace with function body.

func _on_visible_on_screen_notifier_2d_screen_entered() -> void:
	#print("baru masuk")
	pass # Replace with function body.

func _on_d_scoring_body_exited(body: Node2D) -> void:
	print("berhasil keluar")
	if is_touch and StateGlobal.state == StateGlobal.State.PLAY:
		StateGlobal.score += 1
		is_touch = false
		$point.play()
	pass # Replace with function body.

func kena_bird():
	StateGlobal.state = StateGlobal.State.DEATH
	print("hello world")

func _on_pipa_bawah_body_entered(body: Node2D) -> void:
	kena_bird()
	
	pass # Replace with function body.

func _on_pipa_atas_body_entered(body: Node2D) -> void:
	kena_bird()
	pass # Replace with function body.
