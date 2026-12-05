extends Node

const MENU_NO_JOGO: PackedScene = preload("res://cenas/ui/menu/menu_no_jogo.tscn")

@warning_ignore("unused_signal")
signal on_dialog

@warning_ignore("unused_signal")
signal out_dialog

var pode_mover: bool = true

var _menu_atual: MenuNoJogo = null
var _camada_ui: CanvasLayer = null

func _input(event: InputEvent) -> void:
	if not event.is_action_pressed("esc") or get_tree().current_scene.name != "main":
		return
	
	if not is_instance_valid(_menu_atual):
		_camada_ui = CanvasLayer.new()
		_camada_ui.layer = 2
		get_tree().current_scene.add_child(_camada_ui)
		
		_menu_atual = MENU_NO_JOGO.instantiate()
		_camada_ui.add_child(_menu_atual)
		_menu_atual.fechou.connect(_ao_fechar_menu)
	
	if _menu_atual.visible:
		_menu_atual.fechar()
	else:
		pode_mover = false
		_menu_atual.abrir()

func _ao_fechar_menu() -> void:
	pode_mover = true
