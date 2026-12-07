extends Control

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var audio_stream_player: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var panel_opcoes: PanelOpcoes = $panel_opcoes
@onready var camera_2d: Camera2D = $Camera2D

var botoes: Array[Button] = []

func _ready() -> void:
	camera_2d.enabled = false
	
	animation_player.animation_started.connect(_on_animation_started)
	animation_player.animation_finished.connect(_on_animation_finished)
	panel_opcoes.fechou.connect(_ao_fechar_opcoes)
	
	$ColorRect.visible = true
	
	for botao in $"Container-botao".get_children():
		if botao is not Button: continue
		botoes.append(botao)
	
	_desabilitar_botoes(true)
	
	audio_stream_player.play()
	animation_player.play("fade_out")

func _on_animation_started(anim_name: StringName) -> void:
	if anim_name == &"cena1":
		camera_2d.enabled = true

func _on_animation_finished(anim_name: StringName) -> void:
	if anim_name == &"cena1":
		camera_2d.enabled = false

func _on_jogar_pressed() -> void:
	_desabilitar_botoes(true)
	for botao in botoes:
		botao.visible = false
	
	await get_tree().process_frame
	#animation_player.play("cena1")
	#await animation_player.animation_finished
	
	if is_inside_tree() and get_tree() != null:
		get_tree().change_scene_to_file("res://cenas/jogo/Inicio/inicio.tscn")

func _on_sair_pressed() -> void:
	await get_tree().process_frame
	get_tree().quit()

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "fade_out": 
		animation_player.play("fade_in_botoes")
	
	elif anim_name == "fade_in_botoes":
		$Titulo.clicavel = true
		_desabilitar_botoes(false)
	
	$"Container-botao/jogar".grab_focus()

func _on_audio_stream_player_2d_finished() -> void:
	audio_stream_player.play()

func _desabilitar_botoes(valor: bool) -> void:
	for botao in botoes:
		botao.disabled = valor

func _on_opcoes_pressed() -> void:
	_desabilitar_botoes(true)
	panel_opcoes.abrir()

func _ao_fechar_opcoes() -> void:
	_desabilitar_botoes(false)
	$"Container-botao/opcoes".grab_focus()
