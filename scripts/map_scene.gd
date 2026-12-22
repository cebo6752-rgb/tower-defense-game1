extends Node2D

@export_range(1, 2) var map_index: int = 1

const GRASS := Color(0.12, 0.29, 0.23, 1)
const GRID := Color(0.55, 0.78, 0.62, 0.10)
const ROAD_EDGE := Color(0.18, 0.16, 0.15, 1)
const ROAD := Color(0.63, 0.49, 0.34, 1)
const PAD := Color(0.16, 0.55, 0.48, 1)

func _ready() -> void:
	get_viewport().size_changed.connect(queue_redraw)
	_build_hud()
	queue_redraw()

func _draw() -> void:
	var size := get_viewport_rect().size
	draw_rect(Rect2(Vector2.ZERO, size), GRASS)
	for x in range(0, int(size.x) + 48, 48):
		draw_line(Vector2(x, 0), Vector2(x, size.y), GRID, 1.0)
	for y in range(0, int(size.y) + 48, 48):
		draw_line(Vector2(0, y), Vector2(size.x, y), GRID, 1.0)

	var route := _route(size)
	draw_polyline(route, ROAD_EDGE, 56.0, true)
	draw_polyline(route, ROAD, 42.0, true)
	for i in range(route.size()):
		draw_circle(route[i], 4.0, Color(0.94, 0.82, 0.61, 0.8))

	for pad in _pads(size):
		draw_circle(pad, 24.0, Color(0.04, 0.10, 0.11, 0.65))
		draw_circle(pad, 20.0, PAD)
		draw_arc(pad, 20.0, 0.0, TAU, 32, Color(0.70, 0.98, 0.88), 2.0)
		draw_circle(pad, 5.0, Color(0.82, 0.96, 0.88, 0.9))

func _route(size: Vector2) -> PackedVector2Array:
	if map_index == 1:
		return PackedVector2Array([
			Vector2(size.x * 0.02, size.y * 0.30),
			Vector2(size.x * 0.28, size.y * 0.30),
			Vector2(size.x * 0.28, size.y * 0.68),
			Vector2(size.x * 0.58, size.y * 0.68),
			Vector2(size.x * 0.58, size.y * 0.38),
			Vector2(size.x * 0.98, size.y * 0.38)
		])
	return PackedVector2Array([
		Vector2(size.x * 0.02, size.y * 0.72),
		Vector2(size.x * 0.22, size.y * 0.72),
		Vector2(size.x * 0.22, size.y * 0.25),
		Vector2(size.x * 0.50, size.y * 0.25),
		Vector2(size.x * 0.50, size.y * 0.56),
		Vector2(size.x * 0.78, size.y * 0.56),
		Vector2(size.x * 0.78, size.y * 0.34),
		Vector2(size.x * 0.98, size.y * 0.34)
	])

func _pads(size: Vector2) -> Array[Vector2]:
	return [
		Vector2(size.x * 0.15, size.y * 0.52),
		Vector2(size.x * 0.40, size.y * 0.16),
		Vector2(size.x * 0.43, size.y * 0.84),
		Vector2(size.x * 0.72, size.y * 0.80),
		Vector2(size.x * 0.88, size.y * 0.18)
	]

func _build_hud() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)
	var bar := PanelContainer.new()
	bar.anchor_left = 0.02
	bar.anchor_top = 0.02
	bar.anchor_right = 0.98
	bar.anchor_bottom = 0.02
	bar.offset_bottom = 62
	var style := StyleBoxFlat.new()
	style.bg_color = Color(0.035, 0.07, 0.10, 0.92)
	style.border_color = Color(0.28, 0.82, 0.72, 0.65)
	style.set_border_width_all(1)
	style.set_corner_radius_all(14)
	style.content_margin_left = 14
	style.content_margin_right = 14
	bar.add_theme_stylebox_override("panel", style)
	layer.add_child(bar)

	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 12)
	bar.add_child(row)
	var back := Button.new()
	back.text = "← MENÜ"
	back.custom_minimum_size = Vector2(100, 40)
	back.pressed.connect(func(): get_tree().change_scene_to_file("res://scenes/main_menu.tscn"))
	row.add_child(back)

	var title := Label.new()
	title.text = "01  •  YEŞİL VADİ" if map_index == 1 else "02  •  KIYI GEÇİDİ"
	title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	title.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	title.add_theme_color_override("font_color", Color(0.92, 0.97, 0.95))
	title.add_theme_font_size_override("font_size", 16)
	row.add_child(title)

	var note := Label.new()
	note.text = "HARİTA ÖNİZLEMESİ"
	note.visible = get_viewport_rect().size.x > 560.0
	note.add_theme_color_override("font_color", Color(0.55, 0.85, 0.77))
	note.add_theme_font_size_override("font_size", 11)
	row.add_child(note)
