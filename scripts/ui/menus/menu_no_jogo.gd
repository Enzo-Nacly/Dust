class_name MenuNoJogo
extends Panel

signal fechou

@onready var botao_continuar: Button = $MarginContainer/VBoxContainer/continuar
@onready var botao_opcoes: Button = $MarginContainer/VBoxContainer/opcoes
@onready var botao_sair: Button = $MarginContainer/VBoxContainer/sair
@onready var panel_opcoes: PanelOpcoes = $panel_opcoes

func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_CENTER, Control.PRESET_MODE_KEEP_SIZE)
	visible = false
	scale = Vector2.ZERO
	
	botao_continuar.pressed.connect(fechar)
	botao_opcoes.pressed.connect(_on_opcoes_pressed)
	botao_sair.pressed.connect(_on_sair_pressed)
	panel_opcoes.fechou.connect(_ao_fechar_opcoes)

func abrir() -> void:
	pivot_offset = size / 2.0
	scale = Vector2.ZERO
	visible = true
	_desabilitar_botoes(false)
	
	var tween := create_tween().set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "scale", Vector2.ONE, 0.15)
	botao_continuar.grab_focus()

func fechar() -> void:
	if panel_opcoes.visible:
		panel_opcoes.visible = false
		panel_opcoes.scale = Vector2.ZERO
	
	pivot_offset = size / 2.0
	var tween := create_tween().set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN)
	tween.tween_property(self, "scale", Vector2.ZERO, 0.15)
	
	await tween.finished
	visible = false
	fechou.emit()

func _on_opcoes_pressed() -> void:
	_desabilitar_botoes(true)
	panel_opcoes.abrir()

func _ao_fechar_opcoes() -> void:
	_desabilitar_botoes(false)
	botao_opcoes.grab_focus()

func _on_sair_pressed() -> void:
	get_tree().change_scene_to_file("res://cenas/ui/menu/menu_principal.tscn")

func _desabilitar_botoes(valor: bool) -> void:
	botao_continuar.disabled = valor
	botao_opcoes.disabled = valor
	botao_sair.disabled = valor
