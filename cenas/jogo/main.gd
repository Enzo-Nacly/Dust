extends Node2D
@onready var cutscenes: AnimationPlayer = $AnimationPlayer
@onready var animacoes_movimento: AnimationPlayer = $mundo
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Camera2DAnimacao.enabled = true
	$Camera2DAnimacao.make_current()
	cutscenes.play("QuedaInicial")
	await cutscenes.animation_finished
	$Camera2DAnimacao.enabled = false
	$Player/Camera2D.enabled = true
	$Player/Camera2D.make_current()
	animacoes_movimento.play("animacaoMundo")
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	pass
