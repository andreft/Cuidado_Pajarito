extends RigidBody2D

# VARIABLE DE VELOCIDAD
export var velocidad = 1

# Called when the node enters the scene tree for the first time.
func _ready():
	$AnimatedSprite.animation = Global.Estilos["Jugador"]
	pass # Replace with function body.

#NUEVO CODIGO PARA HAPPY BIRD 
func _integrate_forces(state: Physics2DDirectBodyState):
	if state.linear_velocity.y > velocidad * 0.5:
		$AnimatedSprite.rotation = lerp_angle($AnimatedSprite.rotation,$Position2D_Abajo.position.normalized().angle(),0.1)
		pass
	if Input.is_action_just_pressed("ui_up"):
		METODO_VOLAR_FLAPY_BIRD(state)
	pass # Replace with function body.

func METODO_VOLAR_FLAPY_BIRD(state: Physics2DDirectBodyState):
	$Sonido_Sube.play()
	state.linear_velocity = Vector2.UP * velocidad
	$AnimatedSprite.look_at($Position2D_Arriba.global_position)
	pass # Replace with function body.
