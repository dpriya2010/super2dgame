extends Node3D

@onready var MoveStateMachine = $AnimationTree.get("parameters/MotionStateMachine/playback")

func SetMoveState(state_name: String) -> void:
	MoveStateMachine.travel(state_name)

func attack():
	$AnimationTree.set("parameters/OneShot/request", AnimationNodeOneShot.ONE_SHOT_REQUEST_FIRE)

func defend(forward: bool) -> void:
	var tween = create_tween()
	tween.tween_method(_defend_change, 1.0 - float(forward), float(forward), 0.15)
	
func _defend_change(value: float) -> void:
	$AnimationTree.set("parameters/ShieldObj/blend_amount", value)
