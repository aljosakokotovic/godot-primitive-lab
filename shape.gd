extends MeshInstance3D

var rotation_speed: float = 90.0

var size_factor: float = 1.0
var resize_speed: float = 0.8

var colors: Array[Color] = [
	Color.RED,
	Color.BLUE,
	Color.GREEN,
	Color.YELLOW,
	Color.PURPLE
]

var color_index: int = 0
var shape_material: StandardMaterial3D

func _ready() -> void:
	shape_material = StandardMaterial3D.new()
	shape_material.albedo_color = colors[color_index]
	material_override = shape_material
	reset_shape()

func reset_shape() -> void:
	mesh = BoxMesh.new()
	rotation = Vector3.ZERO

	size_factor = 1.0
	scale = Vector3.ONE
	position = Vector3.ZERO

	color_index = 0
	shape_material.albedo_color = colors[color_index]
	
func _unhandled_key_input(event: InputEvent) -> void:
	# Upostevamo prvi pritisk tipke.
	if event is InputEventKey and event.pressed and not event.echo:
		match event.physical_keycode:
			KEY_1:
				mesh = BoxMesh.new()

			KEY_2:
				var sphere := SphereMesh.new()
				sphere.radius = 0.5
				sphere.height = 1.0
				mesh = sphere

			KEY_3:
				var cylinder := CylinderMesh.new()
				cylinder.top_radius = 0.5
				cylinder.bottom_radius = 0.5
				cylinder.height = 1.0
				mesh = cylinder

			KEY_4:
				var cone := CylinderMesh.new()
				cone.top_radius = 0.0
				cone.bottom_radius = 0.5
				cone.height = 1.0
				mesh = cone
			
			KEY_C:
				color_index = (color_index + 1) % colors.size()
				shape_material.albedo_color = colors[color_index]	
				
			KEY_R:
				reset_shape()	
				
func _process(delta: float) -> void:
	# Vrtenje.
	var direction: float = 0.0

	if Input.is_physical_key_pressed(KEY_LEFT):
		direction += 1.0

	if Input.is_physical_key_pressed(KEY_RIGHT):
		direction -= 1.0

	rotate_y(deg_to_rad(rotation_speed * direction * delta))

	# Povecevanje in pomanjsevanje.
	var size_direction: float = 0.0

	if Input.is_physical_key_pressed(KEY_UP):
		size_direction += 1.0

	if Input.is_physical_key_pressed(KEY_DOWN):
		size_direction -= 1.0

	size_factor += size_direction * resize_speed * delta
	size_factor = clampf(size_factor, 0.3, 2.0)

	scale = Vector3.ONE * size_factor

	# Spodnji rob oblike ohranimo na tleh.
	position.y = -0.5 + size_factor / 2.0				
