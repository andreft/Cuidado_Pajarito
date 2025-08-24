extends Area2D

# VELOCIDAD DEL OBSTACULO
export (int) var velocidad = -300

# Called when the node enters the scene tree for the first time.
func _ready():
	$Sonido_Generar.play()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	move_local_x(velocidad*delta)
	if global_position.x <= -1500:
		queue_free()
	pass # Replace with function body.

# TOCO AL JUGADOR
func _on_Obstaculos_body_entered(body):
	if body.is_in_group("JUGADOR"):
		queue_free()
		$Sonido_Golpe.play()
		Global.Juego_En_Curso = false
		#body.queue_free()
	pass # Replace with function body.

# TIMER ELIMINAR EL NODO
func _on_Timer_Eliminar_Obstaculo_timeout():
	queue_free()
	pass # Replace with function body.



func _on_Sonido_Golpe_finished():
	$Sonido_Caida.play()
	pass # Replace with function body.
