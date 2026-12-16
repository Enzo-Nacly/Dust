extends SubViewportContainer

@onready var cutscenes: AnimationPlayer = $"../AnimationPlayer"
@onready var area_interacao: AreaInteracao = $area_interacao
# Aponta para o Label dentro do CanvasLayer que você criou na cena principal
@onready var aviso_label: Label = $"../CanvasLayer/Label"

var concertada: bool = false
const CAMINHO_ITEM_MOTOR: String = "res://resources/pontecilizador_motor_interstellar.tres"

var player_perto: bool = false
var tween_aviso: Tween

func _ready() -> void:
	area_interacao.interacao = Callable(self, "concertar_nave")
	area_interacao.body_entered.connect(_on_body_entered)
	area_interacao.body_exited.connect(_on_body_exited)
	
	# Garante que o texto comece escondido
	aviso_label.visible = false

func concertar_nave() -> void:
	if concertada == false:
		if not player_perto:
			return
		
		if Gerenciador_Inventario.item_correto(CAMINHO_ITEM_MOTOR):
			Gerenciador_Inventario.retirar_item(CAMINHO_ITEM_MOTOR)
			aviso_label.visible = false # Esconde qualquer aviso pendente na hora
			concertada = true
		else:
			mostrar_aviso("O Potencializador de Motor Interstellar da FishShip está quebrado!")
			
	if concertada == true:
		$"../Player/Camera2D".enabled = false
		$"../Camera2DAnimacao".enabled = true
		$"../Camera2DAnimacao".make_current()
		cutscenes.play("Saida")
		await cutscenes.animation_finished
		get_tree().quit()

func mostrar_aviso(texto: String) -> void:
	aviso_label.text = texto
	aviso_label.visible = true
	aviso_label.modulate.a = 1.0
	print("mostrar aviso")
	# Se o jogador apertar interagir de novo, reinicia a contagem sem bugar
	if tween_aviso and tween_aviso.is_running():
		tween_aviso.kill()
	
	
	tween_aviso = create_tween()
	# Espera 3 segundos visível e depois desaparece suavemente em 0.5s
	tween_aviso.tween_interval(3.0)
	tween_aviso.tween_property(aviso_label, "modulate:a", 0.0, 0.5)
	tween_aviso.tween_callback(func(): aviso_label.visible = false)

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_perto = true

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_perto = false
