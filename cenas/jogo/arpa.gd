extends StaticBody2D

@onready var interaction_area: AreaInteracao = $area_interacao
@onready var arpa_grande: Sprite2D = $CanvasLayer/arpa_grande

var player_perto: bool = false

func _ready() -> void:
	arpa_grande.visible = false
	
	interaction_area.interacao = Callable(self, "arpa_musica")
	interaction_area.body_entered.connect(_on_body_entered)
	interaction_area.body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		player_perto = true

func _on_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		player_perto = false
		fechar_arpa()

func arpa_musica() -> void:
	if not player_perto:
		return
		
	if not arpa_grande.visible:
		abrir_arpa()
	else:
		fechar_arpa()

func abrir_arpa() -> void:
	arpa_grande.position = get_viewport_rect().size / 2.0
	arpa_grande.visible = true
	Gerenciador_Jogo.on_dialog.emit()

func fechar_arpa() -> void:
	if arpa_grande.visible:
		arpa_grande.visible = false
		Gerenciador_Jogo.out_dialog.emit()
