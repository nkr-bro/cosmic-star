extends Sprite2D
@export var win_scene: PackedScene
var enemy = preload("res://enemy.tscn")
var count = 0
var c_l = 0 
var l = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if count < 13 or c_l > 0:
		return
	for i in l:
		if is_instance_valid(i):
			return
	if c_l ==0:
		get_tree().change_scene_to_packed(win_scene)
	else:
		get_tree().change_scene_to_file("res://loz_2.tscn")

func _on_timer_timeout() -> void:
	if count <= 12:
		var enemy_s = enemy.instantiate()
		var s = $spawn_p.get_children().pick_random()
		get_tree().current_scene.add_child(enemy_s)
		l.append(enemy_s)
		enemy_s.global_position = s.global_position
		count += 1
	else:
		pass


func _on_area_2d_area_entered(area: Area2D) -> void:
	c_l += 1
	area.queue_free()
	if c_l == 1:
		$CanvasLayer/Panel/Label.text = "1/5"
	if c_l == 2:
		$CanvasLayer/Panel/Label.text = "2/5"
	if c_l == 3:
		$CanvasLayer/Panel/Label.text = "3/5"
	if c_l == 4:
		$CanvasLayer/Panel/Label.text = "4/5"
	if c_l == 5:
		get_tree().call_deferred("change_scene_to_file", "res://loz_1.tscn")
