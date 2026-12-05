extends Node

const TEMPO_TOTAL_ESPERA: float = 1.0
const TEMPO_EXIBICAO_MUDANCA: float = 2.0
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
	if (Input.is_action_just_pressed("cima_inventario") or Input.is_action_just_pressed("baixo_inventario")) and Gerenciador_Jogo.pode_mover:
		ui_inventario.aparecendo = true
		ui_inventario.desaparecendo = false
		tempo_espera = TEMPO_TOTAL_ESPERA
	
	elif tempo_espera != 0.0:
		tempo_espera -= delta
		tempo_espera = max(tempo_espera, 0.0)
	
	elif tempo_espera == 0.0:
		ui_inventario.aparecendo = false
		ui_inventario.desaparecendo = true

func _selecionar_slot() -> void:
	if not Gerenciador_Jogo.pode_mover:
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
	
	item_selecionado_atual = inventario.itens[index_slot_selecionado]

func item_correto(caminho_item_correto: String) -> bool:
	var item: ItemInventario = Gerenciador_Inventario.item_selecionado_atual
	if item == null:
		if DEBUG:
			print("Nenhum item selecionado no inventário.")
		return false
	
	var item_correto_selecionar: ItemInventario = load(caminho_item_correto)
	
	if item == item_correto_selecionar:
		if DEBUG:
			print("ITEM CORRETO")
		return true
		
	return false

func retirar_item(caminho_item_retirar: String, substituir_outro_item: bool = false, caminho_item_substituir: String = "") -> void:
	if inventario.itens.size() == 0: return
	if _quantos_itens_tem() == 0: return
	
	var item_retirado: ItemInventario = load(caminho_item_retirar)
	
	if not substituir_outro_item:
		for i in range(inventario.itens.size()):
			if inventario.itens[i] == null: continue
			
			if inventario.itens[i] == item_retirado:
				inventario.itens[i] = null
				_mostrar_mudanca_inventario()
				return
	else:
		var item_substituir: ItemInventario = load(caminho_item_substituir)
		
		for i in range(inventario.itens.size()):
			if inventario.itens[i] == null: continue
			
			if inventario.itens[i] == item_retirado:
				inventario.itens[i] = item_substituir
				_mostrar_mudanca_inventario()
				return

func adicionar_item(caminho_item_adicionar: String) -> void:
	if inventario.itens.size() == 0: return
	if not (inventario.itens.size() > _quantos_itens_tem()): return 
	
	var novo_item: ItemInventario = load(caminho_item_adicionar)
	
	for i in range(inventario.itens.size()):
		if inventario.itens[i] == null:
			inventario.itens[i] = novo_item
			if DEBUG: print("Item adicionado no slot ", i, ": ", novo_item)
			_mostrar_mudanca_inventario()
			return

func _quantos_itens_tem() -> int:
	if inventario.itens.size() == 0: return 0
	
	var qtd: int = 0
	
	for slot in inventario.itens:
		if not slot == null:
			qtd += 1
	return qtd


func _atualizar_ui() -> void:
	if ui_inventario == null: return
	ui_inventario.atualizar_ui()

func _mostrar_mudanca_inventario(tempo_exibicao: float = TEMPO_EXIBICAO_MUDANCA) -> void:
	if ui_inventario == null: return
	
	_atualizar_ui()
	ui_inventario.tocar_mudanca_inventario()
	
	ui_inventario.aparecendo = true
	ui_inventario.desaparecendo = false
	tempo_espera = tempo_exibicao
