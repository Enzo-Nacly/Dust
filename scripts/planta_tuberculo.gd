extends Planta

const CAMINHO_SEMENTE: String = "res://resources/semente_arvore_tuberculo.tres"
const CAMINHO_FRUTA: String = "res://resources/fruta_tuberculo.tres"

@onready var area_interacao: AreaInteracao = $area_interacao

var semente_plantada: bool = false
var esta_totalmente_crescida:
	get: return _esta_com_fruto()
var pode_colher_fruta: bool = false

func _ready() -> void:
	super._ready()
	
	animation_player.stop()
	animation_player.play(nome_animacao_padrao)
	animation_player.pause()
	animation_player.seek(0.0, true)
	
	sprite.frame = 0
	progresso = 0.0
	
	area_interacao.interacao = Callable(self, "plantar_semente")

func _process(delta: float) -> void:
	if semente_plantada:
		super._process(delta)
		
		if esta_totalmente_crescida and not pode_colher_fruta:
			pode_colher_fruta = true
			area_interacao.interacao = Callable(self, "pegar_fruta")
			area_interacao.interagivel = true
	else:
		self.sprite.frame = 0

func plantar_semente() -> void:
	if Gerenciador_Inventario.item_correto(CAMINHO_SEMENTE):
		semente_plantada = true
		Gerenciador_Inventario.retirar_item(CAMINHO_SEMENTE)
		area_interacao.interagivel = false

func pegar_fruta() -> void:
	Gerenciador_Inventario.adicionar_item(CAMINHO_FRUTA)
	area_interacao.interagivel = false
	
	trocar_animacao("crescendo_sem_fruta")

func _esta_com_fruto() -> bool:
	if self.animation_player.current_animation_position == animation_player.current_animation_length:
		return true
	
	else: return false
