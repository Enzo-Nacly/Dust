extends Node2D

const CAMINHO_SEMENTE_TUBERCULO: String = "res://resources/semente_arvore_tuberculo.tres"

@export var debug: bool = false

@onready var interaction_area: AreaInteracao = $InteractionArea

func _ready() -> void:
	interaction_area.interacao = Callable(self, "intracao_broto")

	interaction_area.body_entered.connect(_on_body_entered)
	interaction_area.body_exited.connect(_on_body_exited)

func _on_body_entered(_body: Node2D) -> void:
	pass

func _on_body_exited(_body: Node2D) -> void:
	pass

func intracao_broto() -> void:
	if debug:
		print("interagiu com broto")
	
	if not GerenciadorInventario.item_correto(CAMINHO_SEMENTE_TUBERCULO): return
	
	
