class_name FuncaoVerificarItem 
extends FuncaoCondicional

@export var caminho_item: String

func verificar_condicao() -> bool:
	return Gerenciador_Inventario.item_correto(caminho_item)
