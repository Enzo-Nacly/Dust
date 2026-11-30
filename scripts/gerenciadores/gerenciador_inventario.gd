extends Node

const TEMPO_TOTAL_ESPERA: float = 1.0
const DEBUG: bool = false

var index_slot_selecionado: int = 0
var tempo_espera: float = TEMPO_TOTAL_ESPERA

var inventario: Inventario = null
var ui_inventario: UIInventario = null

var item_selecionado_atual: ItemInventario = null

func _process(delta: float) -> void:
	if not ui_inventario: return
	
	_temporazicao_visualizao(delta)
	_selecionar_slot()

func _temporazicao_visualizao(delta: float) -> void:
	if (Input.is_action_just_pressed("cima_inventario") or Input.is_action_just_pressed("baixo_inventario")) and Game_Manager.can_move:
		ui_inventario.aparecendo = true
		tempo_espera = TEMPO_TOTAL_ESPERA
		#print("mostra")
	
	elif tempo_espera != 0.0:
		tempo_espera -= delta
		tempo_espera = max(tempo_espera, 0.0)
	
	elif tempo_espera == 0.0:
		ui_inventario.aparecendo = false
		ui_inventario.desaparecendo = true

func _selecionar_slot() -> void:
	if not Game_Manager.can_move:
		return
	
	if not inventario or not ui_inventario:
		return
	
	var quantidade_slots: int = ui_inventario.slots.size()
	
	if quantidade_slots == 0:
		return
	
	if Input.is_action_just_pressed("cima_inventario"):
		index_slot_selecionado -= 1
	
	elif Input.is_action_just_pressed("baixo_inventario"):
		index_slot_selecionado += 1
	
	# Faz o índice voltar ao início ou ao final automaticamente.
	index_slot_selecionado = posmod(
		index_slot_selecionado,
		quantidade_slots
	)
	
	# Verifica se existe um item correspondente ao slot.
	if index_slot_selecionado >= inventario.itens.size():
		push_error("O inventário possui menos itens que slots disponíveis.")
		return
	
	ui_inventario._selecionar_slot(index_slot_selecionado)
	
	#print(index_slot_selecionado)
	
	item_selecionado_atual = inventario.itens[index_slot_selecionado]

func item_correto(caminho_item_correto: String) -> bool:
	var item: ItemInventario = GerenciadorInventario.item_selecionado_atual
	if item == null:
		if DEBUG:
			print("Nenhum item selecionado no inventário.")
		return false
		
	if item.resource_path == caminho_item_correto:
		if DEBUG:
			print("ITEM CORRETO")
		return true
		
	return false
