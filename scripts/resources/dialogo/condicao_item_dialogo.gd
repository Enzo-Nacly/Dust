class_name CondicaoItemDialogo
extends DialogoExport

@export var item_necessario: ItemInventario
@export var precisar_estar_selecionado: bool = false

@export var dialogo_se_possuir: Array[DialogoExport]
@export var dialogo_se_nao_possuir: Array[DialogoExport]
