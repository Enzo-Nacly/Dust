class_name PanelOpcoes
extends Panel

signal fechou

@onready var botao_voltar: Button = $MarginContainer/VBoxContainer/voltar

func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_CENTER, Control.PRESET_MODE_KEEP_SIZE)
	visible = false
	scale = Vector2.ZERO
	botao_voltar.pressed.connect(fechar)

func abrir() -> void:
	pivot_offset = size / 2.0
	scale = Vector2.ZERO
	visible = true
	
	var tween := create_tween().set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "scale", Vector2.ONE, 0.15)
	botao_voltar.grab_focus()

func fechar() -> void:
	pivot_offset = size / 2.0
	var tween := create_tween().set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN)
	tween.tween_property(self, "scale", Vector2.ZERO, 0.15)
	
	await tween.finished
	visible = false
	fechou.emit()
