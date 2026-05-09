extends Node2D

var _time: float = 0.0
var _bubbles: Array = []

func _ready() -> void:
	for i in range(22):
		_bubbles.append({
			"pos": Vector2(randf_range(0, 480), randf_range(0, 720)),
			"radius": randf_range(3.0, 10.0),
			"speed": randf_range(20.0, 55.0),
			"wobble": randf_range(0.0, TAU),
			"phase": randf_range(0.0, TAU),
		})

func _process(delta: float) -> void:
	_time += delta
	for b in _bubbles:
		b["pos"].y -= b["speed"] * delta
		b["pos"].x += sin(_time * 1.5 + b["wobble"]) * 0.6
		if b["pos"].y < -20:
			b["pos"].y = 740.0
			b["pos"].x = randf_range(0, 480)
	queue_redraw()

func _draw() -> void:
	# Gradient bands for depth effect
	for i in range(8):
		var t := float(i) / 8.0
		var band_color := Color(
			0.04 + t * 0.06,
			0.18 + t * 0.08,
			0.45 + t * 0.1,
			0.15
		)
		draw_rect(Rect2(0, i * 90, 480, 92), band_color)

	# Light rays from top
	for r in range(5):
		var ray_x := 60.0 + r * 90.0
		var sway := sin(_time * 0.4 + r * 1.2) * 18.0
		var ray_pts := PackedVector2Array([
			Vector2(ray_x - 12 + sway, -10),
			Vector2(ray_x + 12 + sway, -10),
			Vector2(ray_x + 60 + sway * 0.4, 720),
			Vector2(ray_x - 60 + sway * 0.4, 720),
		])
		draw_colored_polygon(ray_pts, Color(0.5, 0.8, 1.0, 0.025))

	# Bubbles
	for b in _bubbles:
		var alpha := 0.15 + sin(_time * 2.0 + b["phase"]) * 0.06
		draw_arc(b["pos"], b["radius"], 0, TAU, 16, Color(0.7, 0.9, 1.0, alpha), 1.2)
		draw_arc(b["pos"], b["radius"] * 0.35, deg_to_rad(210), deg_to_rad(290), 8, Color(1.0, 1.0, 1.0, alpha * 0.8), 1.0)

	# Seaweed at bottom
	for w in range(6):
		var wx := 40.0 + w * 72.0
		var pts := PackedVector2Array()
		var seg := 8
		for s in range(seg + 1):
			var t := float(s) / float(seg)
			var x := wx + sin(_time * 1.2 + w * 0.9 + t * PI) * 12.0 * t
			var y := 720 - t * 80.0
			pts.append(Vector2(x, y))
		draw_polyline(pts, Color(0.1, 0.5, 0.25, 0.6), 4.0)
		draw_polyline(pts, Color(0.15, 0.65, 0.3, 0.3), 2.0)
