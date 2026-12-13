extends Area2D

var e = preload("res://enemy_b.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _physics_process(delta: float) -> void:
	position.y += 10 * delta


func _on_timer_timeout() -> void:
	var ata = e.instantiate()
	get_tree().current_scene.add_child(ata)
	ata.global_position = $a.global_position
