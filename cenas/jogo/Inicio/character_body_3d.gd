extends CharacterBody3D


@onready var cutscenes: AnimationPlayer = $"../AnimationPlayer"
@onready var NaviCuts: Node3D = $"../NaveNovaCutscene"
@onready var camera: Camera3D = $Camera3D
@onready var som_explosao: AudioStreamPlayer = $"../../../ElevenLabsExplosãoAlta"

var SPEED: float = 5.0
var distancia_inicial: Vector3
var batidas: int = 0
var ultimo_meteoro: Object = null
var morrendo: bool = false 

func _ready() -> void:
	distancia_inicial = camera.global_position - global_position

func _process(delta: float) -> void:
	camera.global_position = global_position + distancia_inicial 

func _physics_process(delta: float) -> void:
	if morrendo:
		return

	if visible == true:
		SPEED = 30.0
	else:
		SPEED = 0.0
		
	velocity = -transform.basis.z * SPEED
	
	if Input.is_action_pressed("ui_right"):
		rotate_object_local(Vector3.BACK, -1.0 * delta)
	if Input.is_action_pressed("ui_left"):
		rotate_object_local(Vector3.BACK, 1.0 * delta)
	if Input.is_action_pressed("ui_up"):
		rotate_object_local(Vector3.RIGHT, -1.0 * delta)
	if Input.is_action_pressed("ui_down"):
		rotate_object_local(Vector3.RIGHT, 1.0 * delta)

	move_and_slide()

	for i in get_slide_collision_count():
		var colisao: KinematicCollision3D = get_slide_collision(i)
		if colisao == null:
			continue
			
		var objeto: Object = colisao.get_collider()
		if objeto == null:
			continue
			
		
		if objeto is StaticBody3D and objeto != ultimo_meteoro:
			ultimo_meteoro = objeto
			batidas += 1
			print("Bateu! Total: ", batidas)
			if som_explosao:
				som_explosao.play()
			if batidas >= 4:
				morrendo = true
				iniciar_morte()
				break
		ultimo_meteoro.queue_free()

func iniciar_morte() -> void:
	visible = false
	NaviCuts.visible = true
	$"../Camera3Dcutscene".current = true
	cutscenes.play("Caindo")
	await cutscenes.animation_finished
	get_tree().change_scene_to_file("res://cenas/jogo/main.tscn")
