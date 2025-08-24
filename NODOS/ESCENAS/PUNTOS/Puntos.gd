extends Area2D

# PRE CARGAR OTROS NODOS
var Puntos_0 = load("res://NODOS/ESCENAS/PUNTOS/Punto_0.tscn")
var Puntos_1 = load("res://NODOS/ESCENAS/PUNTOS/Punto_1.tscn")
var Puntos_2 = load("res://NODOS/ESCENAS/PUNTOS/Punto_2.tscn")
var Puntos_3 = load("res://NODOS/ESCENAS/PUNTOS/Punto_3.tscn")

# BORRAR
var puntos_local = 0

# Called when the node enters the scene tree for the first time.
func _ready():
	$AnimatedSprite.frame = int(rand_range(-1,4))
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	move_local_x(-300*delta)
	pass # Replace with function body.

# AREA ES TOCADA POR EL JUGADOR
func _on_Puntos_body_entered(body):
	if body.is_in_group("JUGADOR"):
		METODO_MOSTRAR_PUNTOS_PANTALLA()
	pass # Replace with function body.

# TIMER ELIMINAR NODO
func _on_Timer_Dead_timeout():
	queue_free()
	pass # Replace with function body.

# METODO PUNTOS
func METODO_MOSTRAR_PUNTOS_PANTALLA():
	# CONDICIONAL PUNTO 0 AZUL
	if $AnimatedSprite.frame == 0:
		Global.Puntos += 0
		queue_free()
		MOSTRAR_PUNTOS_0()
	
	# SEGUNDA CONDICIONAL 1 
	if $AnimatedSprite.frame == 1:
		Global.Puntos += 1
		queue_free()
		MOSTRAR_PUNTOS_1()
	
	# TERCERA CONDICIONAL 2
	if $AnimatedSprite.frame == 2:
		Global.Puntos += 2
		queue_free()
		MOSTRAR_PUNTOS_2()
	
	# CUARTA CONDICIONAL 3
	if $AnimatedSprite.frame == 3:
		Global.Puntos += 3
		queue_free()
		MOSTRAR_PUNTOS_3()
	pass # Replace with function body.

# METODO GENEAR PUNTOS EN LA PANTALLA
func MOSTRAR_PUNTOS_0():
	var Obj_Puntos_0 = Puntos_0.instance()
	Obj_Puntos_0.global_position = $Position2D_Puntos_Pantalla.global_position
	get_parent().call_deferred("add_child",Obj_Puntos_0)
	pass # Replace with function body.

# METODO GENEAR PUNTOS EN LA PANTALLA
func MOSTRAR_PUNTOS_1():
	var Obj_Puntos_1 = Puntos_1.instance()
	Obj_Puntos_1.global_position = $Position2D_Puntos_Pantalla.global_position
	get_parent().call_deferred("add_child",Obj_Puntos_1)
	pass # Replace with function body.
	
# METODO GENEAR PUNTOS EN LA PANTALLA
func MOSTRAR_PUNTOS_2():
	var Obj_Puntos_2 = Puntos_2.instance()
	Obj_Puntos_2.global_position = $Position2D_Puntos_Pantalla.global_position
	get_parent().call_deferred("add_child",Obj_Puntos_2)
	pass # Replace with function body.

# METODO GENEAR PUNTOS EN LA PANTALLA
func MOSTRAR_PUNTOS_3():
	var Obj_Puntos_3 = Puntos_3.instance()
	Obj_Puntos_3.global_position = $Position2D_Puntos_Pantalla.global_position
	get_parent().call_deferred("add_child",Obj_Puntos_3)
	pass # Replace with function body.
