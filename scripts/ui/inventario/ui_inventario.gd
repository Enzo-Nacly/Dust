class_name UIInventario
extends Control

const SLOT_INVENTARIO_PRELOAD: PackedScene = preload("res://cenas/ui/inventario/slot_inventario.tscn")

const PITCH_MAXIMO: float = 1.2
const PITCH_MINIMO: float = 1.2
const SONS: Array[AudioStream] = [preload("res://assets/sonoro/sfx/puzzle/lupa_trocando_direcao.wav"), preload("res://assets/sonoro/sfx/adquiriu_item.wav")]

@export var debug: bool = false

@export var cor_slot_selecionado: Color = Color(0, 0, 0, 0.3)
@export var cor_slot_desselecionado: Color = Color(0, 0, 0, 0.1)

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var audio_player: AudioStreamPlayer2D = $AudioStreamPlayer2D

var velocidade_aparecimento: float = 5.0
var velocidade_desaparecimento: float = 1.0
var duracao_animacao: float = 0.0
var progresso_animacao: float = 0.0

var visivel: bool = false
var aparecendo: bool = false
var desaparecendo: bool = true

var inventario: Inventario = null
var slots: Array[SlotInventario]
var index_slot_selecionado: int = 0

func _ready() -> void:
	self.visible = visivel
	duracao_animacao = animation_player.get_animation("aparecendo").length
	
	_setar()

func _process(delta: float) -> void:
	self.visible = visivel
	_fade_in_out(delta)
	
	self.inventario = Gerenciador_Inventario.inventario

func _fade_in_out(delta: float) -> void:
	if aparecendo:
		visivel = true
		progresso_animacao += velocidade_aparecimento * delta

	if desaparecendo:
		progresso_animacao -= velocidade_desaparecimento * delta
	
	progresso_animacao = clamp(progresso_animacao, 0.0, duracao_animacao)
	animation_player.seek(progresso_animacao, true)
	if progresso_animacao == 0.0: visivel = false

func _selecionar_slot(index_slot: int) -> void:
	if !(index_slot >= 0 and index_slot < slots.size()):
		return
	
	# Verifica se o slot realmente mudou antes de tocar o som
	var mudou_slot: bool = (index_slot != index_slot_selecionado)
	
	var slot_antigo_selecionado: Panel = slots[index_slot_selecionado]
	var slot_selecionado: Panel = slots[index_slot]
	
	_setar_cor_slot(slot_antigo_selecionado, cor_slot_desselecionado)
	_setar_cor_slot(slot_selecionado, cor_slot_selecionado)
	
	index_slot_selecionado = index_slot
	
	if mudou_slot:
		tocar_troca_selecao()


func _setar_cor_slot(slot: Panel, cor: Color) -> void:
	var style = slot.get_theme_stylebox("panel").duplicate() as StyleBoxFlat
	style.bg_color = cor
	style.border_color = cor
	slot.add_theme_stylebox_override("panel", style)

func _setar() -> void:
	await get_tree().process_frame
	
	Gerenciador_Inventario.ui_inventario = self
	inventario = Gerenciador_Inventario.inventario
	
	_criar_slots()
	_preencher_slots()
	
	if not slots.is_empty():
		index_slot_selecionado = 0
		_selecionar_slot(0)

func _criar_slots() -> void:
	for slot in slots:
		slot.queue_free()
	slots.clear()
	
	if inventario == null: return
	
	for i in inventario.itens.size():
		var slot: SlotInventario = SLOT_INVENTARIO_PRELOAD.instantiate()
		_setar_cor_slot(slot, cor_slot_desselecionado)
		
		$VBoxContainer.add_child(slot)
		slots.append(slot)

func _preencher_slots() -> void:
	if inventario == null: return
	
	for i in inventario.itens.size():
		slots[i].definir_textura(inventario.itens[i])

func atualizar_ui() -> void:
	inventario = Gerenciador_Inventario.inventario
	_preencher_slots()

func tocar_troca_selecao() -> void:
	# Não interrompe o som de item adquirido se ele ainda estiver tocando
	if audio_player.playing and audio_player.stream == SONS[1]:
		return
		
	audio_player.stream = SONS[0]
	audio_player.volume_db = -10.0
	_tocar_sfx()


func tocar_mudanca_inventario() -> void:
	audio_player.stream = SONS[1]
	audio_player.volume_db = 0.0
	
	var musica: AudioStreamPlayer2D = get_tree().current_scene.get_node_or_null("musica_ambiente")
	var estava_tocando: bool = false
	
	if musica != null and musica.playing:
		musica.stream_paused = true
		estava_tocando = true
	
	_tocar_sfx()
	
	await audio_player.finished
	
	if musica != null and estava_tocando:
		musica.stream_paused = false


func _tocar_sfx() -> void:
	audio_player.pitch_scale = _pitch_som()
	audio_player.play()

func _pitch_som() -> float:
	var valor = randf_range(PITCH_MINIMO, PITCH_MAXIMO)
	return snappedf(valor, 0.1)
