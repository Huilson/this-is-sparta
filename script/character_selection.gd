extends CanvasLayer

@onready var grid_container: GridContainer = $VBoxContainer/GridContainer
@onready var confirm_button: Button = $VBoxContainer/ConfirmButton
@onready var label: Label = $VBoxContainer/Label

func _ready() -> void:
	#Garante que nenhum personagem começe o jogo sem ser selecionado
	Global.selected_char_key = ""
	if confirm_button:
		confirm_button.disabled = true
	
	print("Hora de escolher o personagem!")

func _on_texture_button_pressed(key: String) -> void:
	print("Personagem escolhido: ", key)
	Global.selected_char_key = key
	
	var character_data = Global.characters_data[key]
	label.text = "Herói selecionado: " + character_data.name
