extends CharacterBody2D

#Referência as animações do Personagem
@onready var animacao = $AnimatedSprite2D

#Velocidade de movimento do personagem
@export var speed = 50

#Variavel de controle de estados
var esta_atacando = false

func _physics_process(delta: float) -> void:
	#Esse if espera a animação de ataque terminar
	if esta_atacando:
		return
	
	#Personagem começa parado
	var direcao = Vector2.ZERO
	
	#Pegar os input do teclado para mover o personagem
	direcao.x = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
	direcao.y = Input.get_action_strength("ui_up") - Input.get_action_strength("ui_down")
	
	#Normalizar o vetor(evita correr na diagonal)
	#O Gabriel é um gênio, desculpa estava errado, você e um deus
	velocity = direcao.normalized() * speed
	
	move_and_slide()
	
	#ANIMAÇÕES
	#Se o personagem esta parado, toca a animação correspondente
	if direcao == Vector2.ZERO:
		animacao.play("idle")
	
	#O personagem não está parado
	if direcao.x != 0:
		animacao.play("walk")
		animacao.flip_h = direcao.x < 0
	else:
		animacao.flip_h
		animacao.play("walk")

func _input(event):
	if event.is_action_pressed("atacar") and not esta_atacando:
		attack()
	
func attack():
	esta_atacando = true #Agora ele está no ESTADO de ataque
	speed = Vector2.ZERO #paro o personagem
	animacao.play("attack")



func _on_animated_sprite_2d_animation_finished() -> void:
	#Esse observador cuida quando a animação acaba
	if animacao.animation == "attack":
		#Libera o personagem quando a animação acabar
		esta_atacando = false
