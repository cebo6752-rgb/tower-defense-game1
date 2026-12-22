extends Control

const MAP_ONE := "res://scenes/maps/map_01.tscn"
const MAP_TWO := "res://scenes/maps/map_02.tscn"

var page: Control
var is_compact := false

const BG := Color(0.035, 0.055, 0.09, 1)
const PANEL := Color(0.065, 0.095, 0.15, 0.96)
const ACCENT := Color(0.28, 0.82, 0.72, 1)
const MUTED := Color(0.62, 0.70, 0.80, 1)

func _ready() -> void:
	_build_shell()
	_show_home()
	get_viewport().size_changed.connect(queue_redraw)

func _draw() -> void:
	var size := get_viewport_rect().size
	draw_rect(Rect2(Vector2.ZERO, size), BG)
	for x in range(0, int(size.x) + 80, 64):
		draw_line(Vector2(x, 0), Vector2(x, size.y), Color(0.16, 0.25, 0.34, 0.20), 1.0)
	for y in range(0, int(size.y) + 80, 64):
		draw_line(Vector2(0, y), Vector2(size.x, y), Color(0.16, 0.25, 0.34, 0.20), 1.0)
	draw_circle(Vector2(size.x * 0.12, size.y * 0.18), 150.0, Color(0.12, 0.42, 0.48, 0.12))
	draw_circle(Vector2(size.x * 0.88, size.y * 0.82), 210.0, Color(0.18, 0.32, 0.62, 0.10))
	draw_arc(Vector2(size.x * 0.88, size.y * 0.18), 92.0, 0.0, TAU, 64, Color(ACCENT, 0.20), 2.0)

func _build_shell() -> void:
	page = Control.new()
	page.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(page)

func _clear_page() -> void:
	for child in page.get_children():
		child.queue_free()

func _make_panel() -> VBoxContainer:
	var viewport_size := get_viewport_rect().size
	is_compact = viewport_size.x < 520.0 or viewport_size.y < 560.0
	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	page.add_child(center)

	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(minf(420.0, maxf(280.0, get_viewport_rect().size.x - 40.0)), 0)
	panel.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	var style := StyleBoxFlat.new()
	style.bg_color = PANEL
	style.border_color = Color(ACCENT, 0.42)
	style.set_border_width_all(1)
	style.set_corner_radius_all(22)
	style.content_margin_left = 30
	style.content_margin_right = 30
	style.content_margin_top = 18 if is_compact else 28
	style.content_margin_bottom = 18 if is_compact else 28
	panel.add_theme_stylebox_override("panel", style)
	center.add_child(panel)

	var margin := MarginContainer.new()
	margin.add_theme_constant_override("margin_left", 4)
	margin.add_theme_constant_override("margin_right", 4)
	panel.add_child(margin)
	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", 8 if is_compact else 13)
	margin.add_child(column)
	return column

func _heading(column: VBoxContainer, title: String, subtitle: String) -> void:
	var brand := Label.new()
	brand.text = "◆  DEFENSE GRID"
	brand.add_theme_color_override("font_color", ACCENT)
	brand.add_theme_font_size_override("font_size", 13)
	brand.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	column.add_child(brand)

	var title_label := Label.new()
	title_label.text = title
	title_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title_label.add_theme_color_override("font_color", Color(0.94, 0.97, 1.0))
	title_label.add_theme_font_size_override("font_size", 34 if not is_compact else 28)
	column.add_child(title_label)

	var sub := Label.new()
	sub.text = subtitle
	sub.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	sub.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	sub.add_theme_color_override("font_color", MUTED)
	sub.add_theme_font_size_override("font_size", 14)
	column.add_child(sub)

func _make_button(caption: String, primary: bool, action: Callable) -> Button:
	var button := Button.new()
	button.text = caption
	button.custom_minimum_size = Vector2(0, 44 if is_compact else 52)
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	button.add_theme_font_size_override("font_size", 16)
	button.focus_mode = Control.FOCUS_ALL
	var normal := StyleBoxFlat.new()
	normal.bg_color = ACCENT if primary else Color(0.12, 0.17, 0.25, 1)
	normal.border_color = Color(ACCENT, 0.75) if not primary else ACCENT
	normal.set_border_width_all(1)
	normal.set_corner_radius_all(12)
	normal.content_margin_left = 16
	normal.content_margin_right = 16
	var hover := normal.duplicate()
	hover.bg_color = Color(0.38, 0.91, 0.80) if primary else Color(0.17, 0.25, 0.35)
	var pressed := normal.duplicate()
	pressed.bg_color = Color(0.18, 0.62, 0.56) if primary else Color(0.09, 0.13, 0.20)
	button.add_theme_stylebox_override("normal", normal)
	button.add_theme_stylebox_override("hover", hover)
	button.add_theme_stylebox_override("pressed", pressed)
	button.add_theme_stylebox_override("focus", hover)
	button.add_theme_color_override("font_color", Color(0.035, 0.07, 0.10) if primary else Color(0.91, 0.95, 1.0))
	button.pressed.connect(action)
	return button

func _show_home() -> void:
	_clear_page()
	var column := _make_panel()
	_heading(column, "Savunma başlıyor.", "Stratejini kur. Haritanı seç. Üssünü koru.")
	_add_spacer(column, 4 if is_compact else 10)
	column.add_child(_make_button("OYNA", true, _show_maps))
	column.add_child(_make_button("HARİTALAR", false, _show_maps))
	column.add_child(_make_button("AYARLAR", false, _show_settings))
	_add_spacer(column, 3 if is_compact else 6)
	var footer := Label.new()
	footer.text = "HAFİF 2D  •  PC + ANDROID"
	footer.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	footer.add_theme_color_override("font_color", MUTED)
	footer.add_theme_font_size_override("font_size", 11)
	column.add_child(footer)

func _show_maps() -> void:
	_clear_page()
	var column := _make_panel()
	_heading(column, "Harita seç", "Her yol farklı bir savunma planı ister.")
	_add_spacer(column, 8)
	column.add_child(_make_button("01  •  YEŞİL VADİ", true, func(): _open_map(MAP_ONE)))
	column.add_child(_make_button("02  •  KIYI GEÇİDİ", false, func(): _open_map(MAP_TWO)))
	column.add_child(_make_button("GERİ", false, _show_home))

func _show_settings() -> void:
	_clear_page()
	var column := _make_panel()
	_heading(column, "Ayarlar", "Bu ilk sürüm hafiflik ve uyumluluk için tasarlandı.")
	var info := Label.new()
	info.text = "• 2D çizim tabanlı arayüz\n• Düşük grafik yükü\n• PC ve dokunmatik ekranlara uygun büyük butonlar\n\nGörüntü ve ses seçenekleri sonraki aşamada eklenecek."
	info.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	info.add_theme_color_override("font_color", MUTED)
	info.add_theme_font_size_override("font_size", 14)
	column.add_child(info)
	column.add_child(_make_button("GERİ", true, _show_home))

func _open_map(path: String) -> void:
	var error := get_tree().change_scene_to_file(path)
	if error != OK:
		push_error("Harita açılamadı: %s (kod %s)" % [path, error])

func _add_spacer(column: VBoxContainer, height: float) -> void:
	var spacer := Control.new()
	spacer.custom_minimum_size.y = height
	column.add_child(spacer)
