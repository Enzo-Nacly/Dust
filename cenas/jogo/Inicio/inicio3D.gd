extends Node3D
@onready var cutscenes: AnimationPlayer = $SubViewportContainer/SubViewport2/AnimationPlayer
@onready var Nave: CharacterBody3D = $SubViewportContainer/SubViewport2/Nave

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Nave.visible = false
	$SubViewportContainer/SubViewport2/Camera3Dcutscene.current = true
	cutscenes.play("iniciodaGamaplay3d")
	await cutscenes.animation_finished
	Nave.visible = true
	$SubViewportContainer/SubViewport2/Nave/Camera3D.current = true
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	pass
