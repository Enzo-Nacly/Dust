extends Sprite2D

signal acertou_senha # Sinal que o script da "arpa" já estava esperando!

const PITCH_MAXIMO: float = 1.2
const PITCH_MINIMO: float = 0.8
const SENHA_CORRETA: String = "325" # Usando String para o .contains() funcionar

@export var audios: Array[AudioStream]
@export var debug: bool = false

@onready var audio_player: AudioStreamPlayer2D = $"../../../AudioStreamPlayer2D"

var sequencia_digitada: String = ""

func _ready() -> void:
	for child in get_children():
		if child is Button or child is TextureButton:
			var numero_do_botao = child.name.replace("Botao", "")
			child.pressed.connect(_on_botao_pressionado.bind(numero_do_botao))

func _on_botao_pressionado(numero: String) -> void:
	sequencia_digitada += numero
	if debug: print("Sequência atual: ", sequencia_digitada)
	
	tocar_sfx(true)
	verificar_senha()

func verificar_senha() -> void:
	# Como é String, o .contains() funciona e aceita mesmo se o jogador errar antes (ex: "14325")
	if sequencia_digitada.contains(SENHA_CORRETA):
		if debug: print("Senha Correta!")
		
		sequencia_digitada = ""
		tocar_sfx(true)
		acertou_senha.emit() # Avisa o nó pai (arpa) que acertou
		
	# Opcional: se quiser dar som de erro a cada 3 cliques errados
	elif sequencia_digitada.length() >= SENHA_CORRETA.length():
		if debug: print("Sequência incorreta até agora, continuando...")
		# Se quiser resetar ao errar 3 dígitos, descomente as linhas abaixo:
		# tocar_sfx(false)
		# sequencia_digitada = ""

func tocar_sfx(acertou: bool) -> void:
	if audios.is_empty() or audio_player == null:
		return
		
	if acertou:
		audio_player.stream = audios[0]
	elif audios.size() > 1:
		audio_player.stream = audios[1]
	
	audio_player.pitch_scale = _pitch_som()
	audio_player.play()

func _pitch_som() -> float:
	var valor = randf_range(PITCH_MINIMO, PITCH_MAXIMO)
	return snappedf(valor, 0.1)
