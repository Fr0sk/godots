class_name AppThrottle


## Sleep duration (in microseconds) used when the app is unfocused and idle.
const UNFOCUSED_SLEEP_USEC := 100000

static var _downloads_in_progress := 0
static var _is_focused := true


static func on_focus_changed(focused: bool) -> void:
	_is_focused = focused
	_apply()


static func set_downloading(downloading: bool) -> void:
	_downloads_in_progress = maxi(
		0, _downloads_in_progress + (1 if downloading else -1)
	)
	_apply()


static func has_active_downloads() -> bool:
	return _downloads_in_progress > 0


static func _apply() -> void:
	var sleep_usec: int
	if _is_focused or has_active_downloads():
		# Normal sleep duration: keep the main loop (and HTTPRequest polling) fast.
		sleep_usec = ProjectSettings.get(
			"application/run/low_processor_mode_sleep_usec"
		) as int
	else:
		sleep_usec = UNFOCUSED_SLEEP_USEC
	OS.low_processor_usage_mode_sleep_usec = sleep_usec
