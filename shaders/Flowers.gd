extends Node2D

var flower_scene = preload("res://scenes/flower.tscn")

const colors_available = [
	Color(),
	Color(),
	Color(),
	Color(),
	Color(),
	Color(),
]

func _ready():
	var rng = RandomNumberGenerator.new()
	
	for y in range(15) :
		for x in range(15) : 
			var flower_inst = flower_scene.instantiate()
			add_child(flower_inst)
			flower_inst.position = Vector2(x, y) * 50 - Vector2.ONE * (15*50/2.0)
			
			var color_norm = Vector3(rng.randf_range(0, 1.0), rng.randf_range(0, 1.0), rng.randf_range(0, 1.0)).normalized() * 0.5
			flower_inst.get_node("Sprite").material.set("shader_parameter/flower_color", Color(color_norm.x, color_norm.y, color_norm.z))


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
