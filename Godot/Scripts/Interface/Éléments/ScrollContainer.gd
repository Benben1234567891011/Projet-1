extends ScrollContainer

@export var value_snap_vertical: int = 164
@export var slider: VSlider

signal value_changed

func _ready() -> void:
	vertical_scroll_mode = ScrollContainer.SCROLL_MODE_SHOW_NEVER
	scroll_ended.connect(_on_scroll_ended)
	var internal_bar := get_v_scroll_bar()
	internal_bar.changed.connect(_update_slider_limits)
	_update_slider_limits()

func _update_slider_limits() -> void:
	if not slider:
		return
	var v_bar := get_v_scroll_bar()
	var max_scroll: float = max(0.0, v_bar.max_value - v_bar.page)
	slider.min_value = 0.0
	slider.max_value = max_scroll
	slider.set_value_no_signal(max_scroll - scroll_vertical)

func _on_slider_changed(new_value: float):
	scroll_vertical = roundi(slider.max_value - new_value)
	await get_tree().create_timer(0.1).timeout
	value_changed.emit()

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.is_pressed():
		if event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			scroll_vertical += value_snap_vertical
			if slider:
				slider.set_value_no_signal(slider.max_value - scroll_vertical)
			accept_event()
			await get_tree().create_timer(0.1).timeout
			value_changed.emit()
		elif event.button_index == MOUSE_BUTTON_WHEEL_UP:
			scroll_vertical -= value_snap_vertical
			if slider:
				slider.set_value_no_signal(slider.max_value - scroll_vertical)
			accept_event()
			await get_tree().create_timer(0.1).timeout
			value_changed.emit()

func _on_scroll_ended() -> void:
	scroll_vertical = roundi(float(scroll_vertical) / value_snap_vertical) * value_snap_vertical
	await get_tree().create_timer(0.1).timeout
	value_changed.emit()
