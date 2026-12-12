extends Node3D
var weather: Node3D
var camera: Camera3D
var env: Environment
var sun: DirectionalLight3D
func _ready() -> void:
	env = Environment.new()
	var world := WorldEnvironment.new()
	world.environment = env
	add_child(world)
	sun = DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-40, -25, 0)
	add_child(sun)
	camera = Camera3D.new()
	camera.position = Vector3(0, 3, 9)
	add_child(camera)
	camera.look_at(Vector3(0, 1, 0))
	var floor_mesh := MeshInstance3D.new()
	var plane := PlaneMesh.new()
	plane.size = Vector2(80, 80)
	floor_mesh.mesh = plane
	var mat := StandardMaterial3D.new()
	mat.albedo_color = Color("426c4b")
	floor_mesh.material_override = mat
	add_child(floor_mesh)
	for i in range(12):
		var block := MeshInstance3D.new()
		block.mesh = BoxMesh.new()
		block.position = Vector3(sin(i * 1.7) * 6, 0.5, -i * 2.0)
		add_child(block)
	weather = load("res://weather.gd").new()
	add_child(weather)
	weather.setup(env)
	var label := Label.new()
	label.text = "VALES DE AURORA | Weather system study\nOriginal weather controller + minimal demonstration scene\nAutomatic rain / daylight cycle. This is not the full RPG."
	label.position = Vector2(24,24)
	label.add_theme_font_size_override("font_size", 22)
	add_child(label)
func _process(delta: float) -> void:
	weather.advance(delta * 4.0, camera)
	weather.light(env, sun, (sin(weather.clock * 0.04) + 1.0) * 0.5)
