class_name FuncaoDialogo
extends DialogoExport

# exemplo: "GerenciadorInventario"
# se preencheu esse aqui, deixa o caminho node vazio!!
@export var nome_autoload: String = "" 

@export var caminho_node_com_funcao: NodePath
@export var nome_funcao: String
@export var parametros_funcao: Array

@export var esconder_caixa_dialogo: bool
@export var esperar_sinal_para_continuar: String = ""
