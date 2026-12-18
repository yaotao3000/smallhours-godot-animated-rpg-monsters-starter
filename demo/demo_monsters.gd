extends Node3D

var _slime: SmallHoursMonsterActor
var _dragon: SmallHoursMonsterActor

func _ready() -> void:
	var env := Environment.new()
	env.background_mode = Environment.BG_COLOR; env.background_color = Color(0.10, 0.09, 0.18)
	env.ambient_light_energy = 0.72; env.glow_enabled = true
	var we := WorldEnvironment.new(); we.environment = env; add_child(we)
	var light := DirectionalLight3D.new(); light.shadow_enabled = true; light.rotation_degrees = Vector3(-42, 32, 0); add_child(light)
	var fl := MeshInstance3D.new(); var cm := CylinderMesh.new(); cm.top_radius = 8.0; cm.bottom_radius = 8.2; cm.height = 0.2
	fl.mesh = cm; fl.position = Vector3(0, -0.1, 0); add_child(fl)

	_slime = _spawn("01_Emerald_Slime", Vector3(-1.2, 0, 0.2), "Idle")
	_dragon = _spawn("02_Crimson_Dragon_Wyrm", Vector3(1.1, 0, -0.2), "Hover_Idle")
	var cam := Camera3D.new(); add_child(cam)
	cam.look_at_from_position(Vector3(0.0, 2.0, 5.0), Vector3(0.0, 0.9, 0.0), Vector3.UP)
	cam.current = true
	print("STARTER_13_VERIFIED_OK")

func _spawn(id: String, pos: Vector3, idle_a: String) -> SmallHoursMonsterActor:
	var m := SmallHoursMonsterActor.new(); m.position = pos; m.default_idle = idle_a
	var scn: PackedScene = load("res://addons/smallhours_animated_monsters_starter/models/%s.glb" % id)
	m.add_child(scn.instantiate()); add_child(m); return m

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		match event.keycode:
			KEY_1: _slime.play_clip("Move_Hop", true)
			KEY_2: _slime.play_clip("Attack", false)
			KEY_3: _dragon.play_clip("Fire_Attack", false)
			KEY_4: _slime.play_clip("Idle", true); _dragon.play_clip("Hover_Idle", true)
