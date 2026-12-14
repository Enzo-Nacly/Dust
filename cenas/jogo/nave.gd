extends SubViewportContainer


@onready var cutscenes: AnimationPlayer = $"../AnimationPlayer"
@onready var area_interacao: AreaInteracao = $area_interacao
var concertada: bool = false
# Coloque aqui o caminho exato do recurso (.tres) do seu item
const CAMINHO_ITEM_MOTOR: String = "res://resources/pontecilizador_motor_interstellar.tres"


var player_perto: bool = false
#var interagivel: bool = true

func _ready() -> void:
	area_interacao.interacao = Callable(self, "concertar_nave")
	area_interacao.body_entered.connect(_on_body_entered)
	area_interacao.body_exited.connect(_on_body_exited)

func concertar_nave() -> void:
	if concertada == false:
		if not player_perto:
			return
		
		if Gerenciador_Inventario.item_correto(CAMINHO_ITEM_MOTOR):
			Gerenciador_Inventario.retirar_item(CAMINHO_ITEM_MOTOR)
			
			# --- AÇÃO DE CONSERTAR A NAVE ---
			print("Nave consertada com sucesso!")
			concertada = true
		else:
			print("Você precisa selecionar o Potencializador de Motor Interstellar!")
	if concertada == true:
		$"../Player/Camera2D".enabled = false
		$"../Camera2DAnimacao".enabled = true
		$"../Camera2DAnimacao".make_current()
		cutscenes.play("Saida")
		await cutscenes.animation_finished
		get_tree().quit()
	
	
	
func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_perto = true

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_perto = false
