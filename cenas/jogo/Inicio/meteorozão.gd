extends StaticBody3D

@export var nave: Node3D 

func _ready() -> void:
	if get_meta("eh_clone", false):
		return
		
	var centro := nave.global_position if nave else global_position
	var frente := -nave.global_transform.basis.z if nave else Vector3.FORWARD
	var direita := nave.global_transform.basis.x if nave else Vector3.RIGHT
	var cima := nave.global_transform.basis.y if nave else Vector3.UP
	
	for i in range(3000):
		var clone := self.duplicate()
		clone.set_meta("eh_clone", true)
		get_parent().add_child.call_deferred(clone)
		
		var dist_frente: float = lerp(-15.0, 120.0, pow(randf(), 0.6))
		var dist_lado: float = randf_range(-50.0, 50.0)
		var dist_altura: float = randf_range(-50.0, 50.0)

		var deslocamento := (frente * dist_frente) + (direita * dist_lado) + (cima * dist_altura)
		
		if deslocamento.length() < 12.0:
			deslocamento = deslocamento.normalized() * 12.0
			
		clone.position = centro + deslocamento
		clone.rotation = Vector3(
			randf_range(0.0, TAU),
			randf_range(0.0, TAU),
			randf_range(0.0, TAU)
		)
	
	queue_free()
