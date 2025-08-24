extends Node2D

var int_plane = 1
var int_nivel = 1

# Called when the node enters the scene tree for the first time.
func _ready():
	Global.CARGAR_JUEGO()
	$Control_Puntaje/Label_Cargar_Max_Puntos.text = str(Global.Maximo_Puntos)
	pass # Replace with function body.

############# MOVER ESTRELLAS #############
func _process(delta):
	# MOVER FONDO
	$Control_Backgroud/Backgroud_1.scroll_base_offset.x -= 0.7 
	# MOVER PERSONAJE
	$Control_Elegir/Control_Elegir_Pajaro/Control_Pajaro/Textura_Pajaro.texture = load("res://IMAGENES/Bird/Pajaros/Pajaros"+str(int_plane)+".png")
	if int_plane == 1:
		Global.Estilos["Jugador"] = "Pajaro1"
	if int_plane == 2:
		Global.Estilos["Jugador"] = "Pajaro2"
	if int_plane == 3:
		Global.Estilos["Jugador"] = "Pajaro3"
	if int_plane == 4:
		Global.Estilos["Jugador"] = "Pajaro4"
	if int_plane == 5:
		Global.Estilos["Jugador"] = "Pajaro5"
	if int_plane == 6:
		Global.Estilos["Jugador"] = "Pajaro6"
	if int_plane == 7:
		Global.Estilos["Jugador"] = "Pajaro7"
	if int_plane == 8:
		Global.Estilos["Jugador"] = "Pajaro8"
	if int_plane == 9:
		Global.Estilos["Jugador"] = "Pajaro9"
	# MOVER NIVEL
	$Control_Elegir/Control_Elegir_Nivel/Control_Nivel/Textura_Nivel.texture = load("res://IMAGENES/Backgrounds/"+str(int_nivel)+".png")
	if int_nivel == 1:
		Global.Niveles["Nivel"] = "1"
	if int_nivel == 2:
		Global.Niveles["Nivel"] = "2"
	if int_nivel == 3:
		Global.Niveles["Nivel"] = "3"
	if int_nivel == 4:
		Global.Niveles["Nivel"] = "4"
	if int_nivel == 5:
		Global.Niveles["Nivel"] = "5"
	if int_nivel == 6:
		Global.Niveles["Nivel"] = "6"
#############  FIN  #############

# BOTON SELECIONAR 
func _on_Button_Seleccionar_pressed():
	$Control_Titulo.visible = false
	$Control_Puntaje.visible = false
	$Control_Seleccionar.visible = false	
	$Control_Elegir.visible = true
	pass # Replace with function body.

# BOTON IZQUIERDO PAJARO
func _on_Button_Pajaro_Iz_pressed():
	int_plane -= 1
	if int_plane <= 0:
		int_plane = 9
	pass # Replace with function body.

# BOTON DERECHO PAJARO
func _on_Button_Pajaro_Dr_pressed():
	int_plane += 1
	if int_plane > 9:
		int_plane = 1
	pass # Replace with function body.

# BOTON NIVEL IZQUIERDO
func _on_Button_Nivel_Iz_pressed():
	int_nivel -= 1
	if int_nivel <= 0:
		int_nivel = 6
	pass # Replace with function body.

#BOTON NIVEL DERECHO
func _on_Button_Nivel_Dr_pressed():
	int_nivel += 1
	if int_nivel > 6:
		int_nivel = 1
	pass # Replace with function body.

#BOTON JUGAR
func _on_Button_Play_pressed():
	get_tree().change_scene("res://NODOS/NIVEL/NIVEL_1.tscn")
	pass # Replace with function body.
