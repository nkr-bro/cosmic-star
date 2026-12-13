extends CharacterBody2D

var bul1 = preload("res://bul.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	var direction = Input.get_axis("ui_left","ui_right")
	velocity.x = direction * 500
	move_and_slide()
	if Input.is_action_just_pressed("attack"):
		var bul2 = bul1.instantiate()
		get_tree().current_scene.add_child(bul2)
		bul2.global_position = global_position
