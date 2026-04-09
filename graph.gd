extends Node2D

@export var min_y: float = 0.0
@export var max_y: float = 1.0
@export var line_resolution: int = 100
@export var sample_interval: float = 0.1

const right_bound: float = 1024
const left_bound: float = -1024
const top_bound: float = -256
const bottom_bound: float = 256

const colors: Array[Color] = [Color(0.9, 0.288, 0.288, 1.0), Color(0.262, 0.82, 0.365, 1.0), Color(0.32, 0.456, 1.0, 1.0)]

class Tracker:
	var line: Line2D
	var node: NodePath
	var property: String

var trackers: Array[Tracker]
var t_elapsed: float = 0.0
	

func add_tracker(tracked_node: NodePath, tracked_property: String) -> void:
	var new_tracker := Tracker.new()
	new_tracker.node = tracked_node
	new_tracker.property = tracked_property
	
	new_tracker.line = Line2D.new()	
	var starting_point := Vector2(right_bound, 0)
	var stopping_point := Vector2(left_bound, 0)
	for i in range(line_resolution):
		new_tracker.line.add_point(lerp(starting_point, stopping_point, float(i) / (line_resolution - 1)))
	new_tracker.line.default_color = colors[trackers.size() % 3]
	
	trackers.push_back(new_tracker)
	add_child(new_tracker.line)


func _process(delta: float) -> void:
	t_elapsed += delta
	
	if t_elapsed < sample_interval:
		return
	
	t_elapsed -= sample_interval
	
	var i = 0
	while i < trackers.size():
		var node := get_node(trackers[i].node)
		if not is_instance_valid(node):
			trackers.remove_at(i)
			print("Removed tracker for node " + str(trackers[i].node))
			continue
		var new_value = node.get(trackers[i].property)
		if new_value is not float:
			new_value = float(new_value)
		new_value = lerp(bottom_bound, top_bound, (new_value - min_y) / (max_y - min_y))
		var old_value: Vector2
		for point_idx in range(trackers[i].line.get_point_count()):
			old_value = trackers[i].line.get_point_position(point_idx)
			trackers[i].line.set_point_position(point_idx, Vector2(old_value.x, new_value))
			new_value = old_value.y
		i += 1
