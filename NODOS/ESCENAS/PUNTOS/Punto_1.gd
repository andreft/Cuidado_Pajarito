extends Node2D

# Called when the node enters the scene tree for the first time.
func _ready():
	$Animation_Puntos.play("Animation_Puntos_G")
	$Sonido_Puntos.play()
	pass # Replace with function body.

# TIMER ELIMINAR EL NODO
func _on_Timer_Dead_timeout():
	queue_free()
	pass # Replace with function body.

# DEJAR DE SONAR Y ELIMINAR EL NODO
func _on_Sonido_Puntos_finished():
	queue_free()
	pass # Replace with function body.
