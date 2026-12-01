extends Sprite2D

const VELOCIDADE: float = 16.5
const ROTACAO_CLIQUE: float = -25.0
const ESCALA_CLIQUE: Vector2 = Vector2(0.35, 0.35)

const TEMPO_PARA_SUMIR: float = 2.0
const DURACAO_FADE: float = 0.5

var tempo_inativo: float = 0.0
var visivel: bool = false
var tween_fade: Tween

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	
	self.modulate.a = 0.0

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		tempo_inativo = 0.0
		if not visivel:
			_mudar_visibilidade(true)

func _process(delta: float) -> void:
	_posicionar(delta)
	_on_clique(delta)
	
	_controlar_inatividade(delta)

func _controlar_inatividade(delta: float) -> void:
	if visivel:
		tempo_inativo += delta
		if tempo_inativo >= TEMPO_PARA_SUMIR:
			_mudar_visibilidade(false)

func _mudar_visibilidade(aparecer: bool) -> void:
	visivel = aparecer
	if tween_fade:
		tween_fade.kill()
	
	tween_fade = create_tween()
	var alfa_alvo: float = 1.0 if aparecer else 0.0
	tween_fade.tween_property(self, "modulate:a", alfa_alvo, DURACAO_FADE)

func _posicionar(delta: float) -> void:
	self.global_position = lerp(self.global_position, get_global_mouse_position(), VELOCIDADE * delta)

func _on_clique(delta: float) -> void:
	var rotacao_querida: float = ROTACAO_CLIQUE if Input.is_action_just_pressed("mouse_esquerdo") else 0.0
	self.rotation_degrees = lerp(self.rotation_degrees, rotacao_querida, VELOCIDADE * delta)
	
	var escala_querida: Vector2 = ESCALA_CLIQUE if Input.is_action_just_pressed("mouse_esquerdo") else Vector2(1.0, 1.0)
	self.scale = lerp(self.scale, escala_querida, VELOCIDADE * delta)
