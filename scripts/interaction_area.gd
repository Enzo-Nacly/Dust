class_name AreaInteracao
extends Area2D

@export var action_name: String = "interacao"

var interagivel: bool = true:
	set(valor):
		if interagivel == valor: return
		interagivel = valor
		
		if not interagivel:
			Gerenciador_Interacao.unregister_area(self)
		elif has_overlapping_bodies():
			Gerenciador_Interacao.register_area(self)

var interacao: Callable = func():
	pass

func _on_body_entered(_body: Node2D) -> void:
	if not interagivel: return
	
	Gerenciador_Interacao.register_area(self)

func _on_body_exited(_body: Node2D) -> void:
	Gerenciador_Interacao.unregister_area(self)
