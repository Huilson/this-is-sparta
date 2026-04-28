#Script GLOBAL
extends Node2D

var characters_data = {
	"cleriga":{
		"name" : "Clériga",
		"portrait" : "res://portrait/cleric(f).png",
		"sprite_sheet" : "res://sprite/cleric.png",
		"offset_frame" : 50#(Coluna x Linha)
	},
	"clerigo":{
		"name" : "Clérigo",
		"portrait" : "res://portrait/cleric(m).png",
		"sprite_sheet" : "res://sprite/cleric.png",
		"offset_frame" : 0#(Linha x Coluna
	},
	"maga":{
		"name" : "Maga",
		"portrait" : "res://portrait/wizard(f).png",
		"sprite_sheet" : "res://sprite/wizard.png",
		"offset_frame" : 50#(Linha x Coluna
	},
	"mago":{
		"name" : "Mago",
		"portrait" : "res://portrait/wizard(m).png",
		"sprite_sheet" : "res://sprite/wizard.png",
		"offset_frame" : 0#(Linha x Coluna
	},
	"guerreira":{
		"name" : "Guerreira",
		"portrait" : "res://portrait/warrior(f).png",
		"sprite_sheet" : "res://sprite/warrior.png",
		"offset_frame" : 50#(Linha x Coluna
	},
	"guerreiro":{
		"name" : "Guerreiro",
		"portrait" : "res://portrait/warrior(m).png",
		"sprite_sheet" : "res://sprite/warrior.png",
		"offset_frame" : 0#(Linha x Coluna
	},
	"arquerira":{
		"name" : "Arqueira",
		"portrait" : "res://portrait/ranger(f).png",
		"sprite_sheet" : "res://sprite/ranger.png",
		"offset_frame" : 50#(Linha x Coluna
	},
	"arqueiro":{
		"name" : "Arqueiro",
		"portrait" : "res://portrait/ranger(m).png",
		"sprite_sheet" : "res://sprite/ranger.png",
		"offset_frame" : 0#(Linha x Coluna)
	}
}

#Varaivel que guarda o ID do personagem escolhido
var selected_char_key : String = ""
