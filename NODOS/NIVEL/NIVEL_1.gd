extends Node2D

var Obstaculo = load("res://NODOS/ESCENAS/OBTACULOS/Obstaculos.tscn")
var Puntos = load("res://NODOS/ESCENAS/PUNTOS/Puntos.tscn")
var Puntos1 = load("res://NODOS/ESCENAS/PUNTOS/Puntos.tscn")
var Puntos2 = load("res://NODOS/ESCENAS/PUNTOS/Puntos.tscn")
var Puntos3 = load("res://NODOS/ESCENAS/PUNTOS/Puntos.tscn")
var Jugador = load("res://NODOS/ESCENAS/JUGADOR/Jugador.tscn")

# Called when the node enters the scene tree for the first time.
func _ready():
	# VARIABLE DE PUNTOS LOCALES
	Global.Puntos = 0
	# RELOJ DEL JUEGO
	Global.Reloj = 0
	PAPEL_TAPIZ_DEL_NIVEL()
	$HUB/Control_Mostrar_Puntos.visible = false
	$HUB/Control_Boton_Pausa.visible = false
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	ANIMAR_FONDO()
	pass # Replace with function body.

# METODO ANIMAR FONDO
func ANIMAR_FONDO():
	$Control_Backgroud/Backgroud_1.scroll_base_offset.x -= 0.7 
	pass # Replace with function body.

# PAPEL TAPIZ QUE SE ACTUALIZA
func PAPEL_TAPIZ_DEL_NIVEL():
	$Control_Backgroud/Backgroud_1/ParallaxLayer/Fondo_1.animation = Global.Niveles["Nivel"]
	$Control_Backgroud/Backgroud_1/ParallaxLayer/Fondo_2.animation = Global.Niveles["Nivel"]
	$Control_Backgroud/Backgroud_1/ParallaxLayer/Fondo_3.animation = Global.Niveles["Nivel"]
	$Control_Backgroud/Backgroud_1/ParallaxLayer/Fondo_4.animation = Global.Niveles["Nivel"]
	pass # Replace with function body.
	
#INICIMOS EL JUEGO CON EL ESTAS LISTO
func _on_Timer_Animar_Ready_timeout():
	$Control_Ready/Animar_Ready.play("Animar_Ready")
	pass # Replace with function body.

# CUADNO LA ANIMACION TERMINA EJECUTA LO SIGUIENTE
func _on_Animar_Ready_animation_finished(anim_name):
	$Control_Mover.visible = true
	$Control_Mover/Control_Timer/Timer_Jugar.start()
	pass # Replace with function body.

#TIMER DE JUGAR E INICIAR EL CONTADOR
func _on_Timer_Jugar_timeout():
	$HUB/Control_Mostrar_Puntos.visible = true
	$HUB/Control_Boton_Pausa.visible = true
	
	## MECANICAS DEL JUEGO
	Global.Reloj += 1
	$HUB.ACTUALIZAR_RELOJ_JUEGO(Global.Reloj)
	
	if Global.Reloj == 4:
		#QUITAR EL CONTROL DE MOVER
		$Control_Mover.visible = false
	if Global.Reloj == 5:
		var Obj_Jugador = Jugador.instance()
		Obj_Jugador.global_position = Vector2(1000,700)
		add_child(Obj_Jugador)
	if Global.Reloj == 1:
		$Control_Obstaculos/Timer_Llamar_Obstaculos.start()
	
	pass # Replace with function body.


func _on_Timer_Llamar_Obstaculos_timeout():
	METODO_GENERAR_OBSTACULOS_PANTALLA()
	pass # Replace with function body.


func METODO_GENERAR_TIMER_OBSTACULOS():
	if $Control_Obstaculos/Timer_Llamar_Obstaculos.is_stopped():
		METODO_GENERAR_OBSTACULOS_PANTALLA()
		$Control_Obstaculos/Timer_Llamar_Obstaculos.start()
	pass

func METODO_GENERAR_OBSTACULOS_PANTALLA():
	# GENERAR OBSTACULO
	var Obj_Obstaculo = Obstaculo.instance()
	Obj_Obstaculo.global_position = Vector2(3756.708, rand_range(-500,600))
	add_child(Obj_Obstaculo)
	
	#GENERAR EL PRIMER PUNTO
	var Obj_Puntos = Puntos.instance()
	Obj_Puntos.global_position = Vector2(Obj_Obstaculo.global_position.x,Obj_Obstaculo.global_position.y+1260)
	add_child(Obj_Puntos)

	#GENERAR EL SEGUNDO PUNTO
	var Obj_Puntos_2 = Puntos1.instance()
	Obj_Puntos_2.global_position = Vector2(Obj_Obstaculo.global_position.x+750,Obj_Obstaculo.global_position.y+750)
	#add_child(Obj_Puntos_2)

	#GENERAR EL TERCER PUNTO
	var Obj_Puntos_3 = Puntos2.instance()
	Obj_Puntos_3.global_position = Vector2(Obj_Obstaculo.global_position.x+850,Obj_Obstaculo.global_position.y+1200)
	#add_child(Obj_Puntos_3)
	
	#GENERAR EL CUARTO PUNTO
	var Obj_Puntos_4 = Puntos3.instance()
	Obj_Puntos_4.global_position = Vector2(Obj_Obstaculo.global_position.x+1350,Obj_Obstaculo.global_position.y+1111)
	#add_child(Obj_Puntos_4)
	pass

# JUGADOR TOCO SUELO
func _on_Borders_Perimetros_body_entered(body):
	if body.is_in_group("JUGADOR"):
		$Control_Perimetro/Sonido_Golpe.play()
		Global.Juego_En_Curso = false
		#body.queue_free()
	pass # Replace with function body.
	pass # Replace with function body.
