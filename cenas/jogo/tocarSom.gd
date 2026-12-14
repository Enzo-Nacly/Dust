extends Area2D

@export var som_arpa: AudioStreamWAV
@export var inicios_5_ultimos: Array[float] = [9.5, 8.33, 11.26]
@export var duracao_cada_nota: float = 0.7
@export var intervalo_entre_notas: float = 0.8
@export var pausa_entre_loops: float = 1.5
@export var pitch_fino: float = 1.8

# Controle do efeito abafado (quanto menor o valor em Hz, mais abafado fica)
@export var frequencia_abafado: float = 800.0
@export var volume_db: float = -4.0

var audio_player: AudioStreamPlayer
var player_dentro: bool = false
var loop_ativo: bool = false
var nome_bus_abafado: String = "BusArpaAbafada"

func _ready() -> void:
	_configurar_bus_abafado()
	
	audio_player = AudioStreamPlayer.new()
	audio_player.stream = som_arpa
	audio_player.bus = nome_bus_abafado
	audio_player.volume_db = volume_db
	add_child(audio_player)
	
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _configurar_bus_abafado() -> void:
	# Cria um canal de áudio exclusivo para não abafar o resto do jogo
	var indice_bus = AudioServer.get_bus_index(nome_bus_abafado)
	if indice_bus == -1:
		AudioServer.add_bus()
		indice_bus = AudioServer.bus_count - 1
		AudioServer.set_bus_name(indice_bus, nome_bus_abafado)
		
		var filtro_abafado = AudioEffectLowPassFilter.new()
		filtro_abafado.cutoff_hz = frequencia_abafado
		AudioServer.add_bus_effect(indice_bus, filtro_abafado)

func _on_body_entered(body: Node2D) -> void:
	if body.name != "Player":
		return
		
	player_dentro = true
	if not loop_ativo:
		iniciar_loop_melodia()

func _on_body_exited(body: Node2D) -> void:
	if body.name != "Player":
		return
		
	player_dentro = false
	if audio_player != null:
		audio_player.stop()

func iniciar_loop_melodia() -> void:
	if som_arpa == null or inicios_5_ultimos.is_empty():
		return
		
	loop_ativo = true
	
	while player_dentro:
		for segundo_inicial in inicios_5_ultimos:
			if not player_dentro:
				break
				
			audio_player.pitch_scale = pitch_fino
			audio_player.play(segundo_inicial)
			
			await get_tree().create_timer(duracao_cada_nota).timeout
			if audio_player != null:
				audio_player.stop()
			
			if not player_dentro:
				break
				
			var pausa = max(0.05, intervalo_entre_notas - duracao_cada_nota)
			await get_tree().create_timer(pausa).timeout
			
		# Espera um pouco antes de repetir as 3 notas novamente
		if player_dentro:
			await get_tree().create_timer(pausa_entre_loops).timeout
			
	loop_ativo = false
