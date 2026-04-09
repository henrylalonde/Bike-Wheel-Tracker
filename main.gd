extends Node

@onready var rotation_graph = $RotationGraph
@onready var hall_graph = $HallEffectGraph
@onready var wheel = $StaticBody2D/PinJoint2D/Wheel

func _ready() -> void:
	rotation_graph.add_tracker(wheel.get_path(), "rotation")
	
	hall_graph.add_tracker(wheel.get_path(), "ha")
	hall_graph.add_tracker(wheel.get_path(), "hb")
	hall_graph.add_tracker(wheel.get_path(), "hc")
