class_name SmallHoursMonsterActor
extends Node3D

@export var default_idle: String = "Idle"
var _ap: AnimationPlayer

func _ready() -> void:
	_ap = _find_ap(self)
	play_clip(default_idle, true)

func play_clip(clip_name: String, loop := false) -> void:
	if _ap == null or not _ap.has_animation(clip_name):
		return
	var anim: Animation = _ap.get_animation(clip_name)
	if anim != null:
		anim.loop_mode = Animation.LOOP_LINEAR if loop else Animation.LOOP_NONE
	_ap.play(clip_name, 0.12)

func _find_ap(n: Node) -> AnimationPlayer:
	if n is AnimationPlayer: return n as AnimationPlayer
	for c in n.get_children():
		var f := _find_ap(c)
		if f != null: return f
	return null
