extends RigidBody2D

const hall_sensor_outputs := [
	Vector3(1, 0, 1),
	# theta_e = -PI / 2
	Vector3(1, 0, 0),
	# theta_e = -PI / 6
	Vector3(1, 1, 0),
	# theta_e = PI / 6
	Vector3(0, 1, 0),
	# theta_e = PI / 2
	Vector3(0, 1, 1),
	# theta_e = 5 * PI / 6
	Vector3(0, 0, 1)
	# theta_e = -5 * PI / 6
]

var ha: float = 0
var hb: float = 0
var hc: float = 0

var grabbed: bool = false
const mouse_force: float = 0.01


func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	# Mouse in viewport coordinates.
	if event is InputEventMouseButton:
		grabbed = event.pressed
	elif event is InputEventMouseMotion:
		if not grabbed:
			return
		var force = mouse_force * event.relative
		apply_force(force, event.global_position - global_position)


func _on_mouse_exited() -> void:
	grabbed = false


func set_hall_outputs() -> void:
	var rotation_index := int(fposmod(3.0*(rotation + 5*PI/6)/PI, 6.0))
	
	var ha_base: float = 5.0/6.0
	var hb_base: float = 3.0/6.0
	var hc_base: float = 1.0/6.0
	var amplitude: float = 1.0/8.0
	
	ha = ha_base + amplitude * (2 * hall_sensor_outputs[rotation_index].x - 1.0)
	hb = hb_base + amplitude * (2 * hall_sensor_outputs[rotation_index].y - 1.0)
	hc = hc_base + amplitude * (2 * hall_sensor_outputs[rotation_index].z - 1.0)


func _physics_process(delta: float) -> void:
	set_hall_outputs()
