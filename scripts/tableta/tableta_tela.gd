extends Sprite2D

#signal acertou_senha

const PITCH_MAXIMO: float = 1.2
const PITCH_MINIMO: float = 0.8
const SENHA_CORRETA: Array = [1, 2, 3, 4, 5]

@export var audios: Array[AudioStream]
@export var debug: bool = false

@onready var audio_player: AudioStreamPlayer2D = $"../../../AudioStreamPlayer2D"
@onready var tabletabertoAnimacao: Sprite2D = $"."

var sequencia_digitada = []

func _ready() -> void:
	for child in get_children():
		if child is Button or child is TextureButton:
			# Passamos o número do botão como argumento para a função
			var numero_do_botao = int(child.name.replace("Botao", ""))
			child.pressed.connect(Callable(self, "_on_botao_pressionado").bind(numero_do_botao))


func _on_botao_pressionado(numero: int) -> void:
	sequencia_digitada.append(numero)
	if debug: print("Sequência atual: ", sequencia_digitada)
	tocar_sfx(true)
	
	if sequencia_digitada.size() == SENHA_CORRETA.size():
		verificar_senha()

func verificar_senha() -> void:
	if sequencia_digitada == SENHA_CORRETA:
		if debug: print("Senha Correta!")
		
		#acertou_senha.emit()
		#area inteeracao
		$"../..".queue_free()
		tocar_sfx(true)
		
		var portas = get_tree().get_nodes_in_group("grupo_porta_da_caverna0")
		
		if portas.size() > 0:
			portas[0].abrir()
		
		tabletabertoAnimacao.visible = false
		Gerenciador_Jogo.out_dialog.emit()
		sequencia_digitada.clear()
		Gerenciador_Jogo.out_dialog.emit()

	else:
		if debug: print("Senha Incorreta! Tente novamente.")
		tocar_sfx(false)
		sequencia_digitada.clear()

func tocar_sfx(acertou: bool) -> void:
	if acertou: audio_player.stream = audios[0]
	else: audio_player.stream = audios[1]
	
	audio_player.pitch_scale = _pitch_som()
	audio_player.play()

func _pitch_som() -> float:
	var valor = randf_range(PITCH_MINIMO, PITCH_MAXIMO)
	return snappedf(valor, 0.1)
