extends CanvasLayer

# Called when the node enters the scene tree for the first time.
func _ready():
	Global.CARGAR_JUEGO()
	Global.Puntos = 0
	$Control_Sonido_Nivel/Sonido_Nivel.play()
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	ACTUALIZAR_RELOJ_JUEGO(Global.Reloj)
	METODO_ACTUALIZAR_PUNTOS_PANTALLA()
	METODO_VALIDAR_GAME_OVER()
	pass # Replace with function body.

# METODO ACTUALIZAR RELOJ
func ACTUALIZAR_RELOJ_JUEGO(reloj_juego):
	$Control_Mostrar_Puntos/Control_Tiempo/Label_Mostrar_Tiempo.text = str(reloj_juego)
	pass # Replace with function body.

# METODO ACTUALIZAR PUNTOS
func METODO_ACTUALIZAR_PUNTOS_PANTALLA():
	$Control_Mostrar_Puntos/Control_Puntos/Label_Mostrar_Puntos.text = str(Global.Puntos)
	pass # Replace with function body.

# METODO VALIDAR GAME OVER
func METODO_VALIDAR_GAME_OVER():
	# CONDICIONAL
	if Global.Juego_En_Curso == false:
		if Global.Puntos > Global.DATOS_JUEGOS["Maximo_Puntos"]:
			Global.DATOS_JUEGOS["Maximo_Puntos"] = Global.Puntos
			Global.GUARDAR_JUEGO()
		# DESACTIVAR AUDIO
		#$Control_Sonido_Nivel/Sonido_Nivel.stop()
		# HACER VISIBLE EL GAME OVER NODO
		$Control_Game_Over.visible = true
		$Control_Game_Over/Control_GO_Audio/Sonido_GAMEOVER.play()
		# ELIMINAR LAS MONTANAS
		#get_tree().call_group("MURO", "queue_free")
		#get_tree().call_group("PUNTOS", "queue_free")
		$Control_Mostrar_Puntos.visible = false
		$Control_Boton_Pausa.visible = false
		$Control_Menu_Pausa.visible = false
		$Control_Winner.visible = false
		###MOSTRAR PUNTOS
		$Control_Game_Over/Control_Puntos_Actuales/Label_GO_Mostrar_Puntos.text = str(Global.Puntos)
		$Control_Game_Over/Control_Maximo_Puntos/Label_GO_Mostrar_Puntos_Max.text = str(Global.Maximo_Puntos)
	pass # Replace with function body.





# BOTON PAUSA ACTIVADA
func _on_Button_Pausa_pressed():
	if get_tree().paused == false:
		get_tree().paused = true
		$Control_Menu_Pausa.visible = true
	else:
		$Control_Menu_Pausa.visible = false
		get_tree().paused = false
	pass # Replace with function body.

# BOTTON CONTINUAR
func _on_Button_Volver_pressed():
	if get_tree().paused == true:
		get_tree().paused = false
		$Control_Menu_Pausa.visible = false
	pass # Replace with function body.

# BOTON HOME
func _on_Button_Home_pressed():
	get_tree().call_deferred("change_scene","res://NODOS/MAIN/MAIN.tscn")
	pass # Replace with function body.

# BOTON SALIR DEL JUEGO
func _on_Button_Salir_pressed():
	get_tree().quit()
	pass # Replace with function body.

# REPETIR NIVEL
func _on_Button_Repetir_pressed():
	Global.Juego_En_Curso = true
	Global.Puntos = 0
	get_tree().paused = false
	get_tree().change_scene("res://NODOS/NIVEL/NIVEL_1.tscn")
	pass # Replace with function body.
