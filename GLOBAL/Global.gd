extends Node
# VARIABLES GLOBALES DEL JUEGO

# ESTILO DE LA NAVE
var Estilos = {"Jugador":"Pajaro1"}
# ESTILO DEL NIVEL
var Niveles = {"Nivel":"1"}
# VARIABLE DE PUNTOS LOCALES
var Puntos = 0
# VARIABLE MAX PUNTOS
var Total_Puntos = 0
# RELOJ DEL JUEGO
var Reloj = 0
# VALIDAR SI EL JUEGO ESTA EN CURSO
var Juego_En_Curso = true
#VARIABLE DE MAX PUNTOS
var Maximo_Puntos = Total_Puntos
# RUTA DE GUARDAR JSON DATA
var Ruta_Save_Game = "user://Save_Game.dat"


var DATOS_JUEGOS: Dictionary = {
	'Maximo_Puntos': Puntos
}

func _ready():
	CARGAR_JUEGO()



func GUARDAR_JUEGO():
	var file = File.new()
	file.open(Ruta_Save_Game, File.WRITE)
	file.store_line(to_json(DATOS_JUEGOS))
	file.close()
	
func CARGAR_JUEGO():
	var file = File.new()
	if file.file_exists(Ruta_Save_Game):
		file.open(Ruta_Save_Game,File.READ)
	else:
		return
	while file.get_position() < file.get_len():
		var DATAJSON = parse_json(file.get_line())
		Maximo_Puntos = DATAJSON['Maximo_Puntos']
	file.close()

func CAMBIAR_PUNTOS(Total_Puntos):
	Maximo_Puntos = Total_Puntos
	DATOS_JUEGOS['Maximo_Puntos'] = Maximo_Puntos
	GUARDAR_JUEGO()
	
