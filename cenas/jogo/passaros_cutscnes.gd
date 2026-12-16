extends Node2D
@onready var animacao: AnimationPlayer = $AnimationPlayer
@onready var area_voar: Area2D = $Area2D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animacao.play("Passaro/passarosDec")
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		print("Entrou na área: ", body.name)
		animacao.stop(true)
		animacao.play("Passaro/passaros voando")
		pass # Replace with function body.


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		await animacao.animation_finished
		await get_tree().create_timer(30).timeout
		animacao.play("Passaro/passarosDec")
		pass # Replace with function body.
