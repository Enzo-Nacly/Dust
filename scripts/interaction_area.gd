class_name AreaInteracao
extends Area2D

@export var action_name: String = "interacao"

var interagivel: bool = true:
	set(valor):
		if interagivel == valor: return
		interagivel = valor
		
		if not interagivel:
			GerenciadorInteracao.unregister_area(self)
		elif has_overlapping_bodies():
			GerenciadorInteracao.register_area(self)

var interacao: Callable = func():
	pass

func _on_body_entered(_body: Node2D) -> void:
	if not interagivel: return
	
	GerenciadorInteracao.register_area(self)

func _on_body_exited(_body: Node2D) -> void:
	GerenciadorInteracao.unregister_area(self)
