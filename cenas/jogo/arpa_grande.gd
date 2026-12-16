extends Sprite2D

signal acertou_senha
var acertou = false
const SENHA_CORRETA: String = "325"

# Arraste o arquivo "hitjam-harp-2026-12-14-0313.wav" aqui no Inspector!
@export var som_arpa: AudioStreamWAV
@export var inicios_5_ultimos: Array[float] = [7.6, 8.8, 10.0, 11.0, 12.0]
@export var duracao_cada_som: float = 0.9

@onready var cutscenes: AnimationPlayer = $"../../../../AnimationPlayer"

var audio_player: AudioStreamPlayer
var sequencia_digitada: String = ""
var token_som: int = 0

func _ready() -> void:
	# Cria um player de áudio global (sem 2D) para tocar sempre alto e claro na tela
	audio_player = AudioStreamPlayer.new()
	audio_player.stream = som_arpa
	add_child(audio_player)
	
	for child in get_children():
		if child is Button or child is TextureButton:
			var numero_do_botao = child.name.replace("Botao", "")
			child.pressed.connect(_on_botao_pressionado.bind(numero_do_botao))

func _on_botao_pressionado(numero: String) -> void:
	sequencia_digitada += numero
	print("Digitado: ", numero, " | Sequência atual: ", sequencia_digitada)
	
	tocar_nota_arpa(int(numero))
	verificar_senha()

func tocar_nota_arpa(numero_botao: int) -> void:
	if som_arpa == null or inicios_5_ultimos.is_empty():
		print("AVISO: Arraste o arquivo .wav no campo 'Som Arpa' no Inspector!")
		return
		
	var indice = clamp(numero_botao - 1, 0, inicios_5_ultimos.size() - 1)
	var segundo_inicial = inicios_5_ultimos[indice]
	
	audio_player.play(segundo_inicial)
	
	token_som += 1
	var meu_token = token_som
	await get_tree().create_timer(duracao_cada_som).timeout
	
	if meu_token == token_som:
		audio_player.stop()

func verificar_senha() -> void:
	if acertou == true:
		return
		
	if sequencia_digitada.contains(SENHA_CORRETA):
		acertou = true
		print("Senha Correta!")
		sequencia_digitada = ""
		visible = false
		Gerenciador_Jogo.out_dialog.emit()
		cutscenes.play("PassarosResolvidos")
		acertou_senha.emit()
