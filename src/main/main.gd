extends Node

const FORCE_GUI_FLAGS: Array[String] = ["--force-gui", "-fg"]

@export_file() var gui_scene_path: String

func _ready() -> void:
	var args := OS.get_cmdline_args()
	var user_args := OS.get_cmdline_user_args()

	if _is_cli_mode(args, user_args):
		Output.push("Run cli mode")
		CliMain.main(args, user_args)
		_exit()
	else:
		Output.push("Run window mode")
		add_child.call_deferred((load(gui_scene_path) as PackedScene).instantiate())
	pass

func _is_cli_mode(args: PackedStringArray, user_args: PackedStringArray) -> bool:
	if _has_any_flag(args, FORCE_GUI_FLAGS) or _has_any_flag(user_args, FORCE_GUI_FLAGS):
		return false
	if args.is_empty():
		return false

	var grammar := CliGrammar.new(GodotsCommands.commands)
	var first := args[0]

	if first.begins_with("-"):
		return grammar.supports_flag("", "", first)

	return grammar.supports_verb("", first) or grammar.supports_namespace(first)

func _has_any_flag(args: PackedStringArray, flags: Array[String]) -> bool:
	for flag: String in flags:
		if args.has(flag):
			return true
	return false

func _exit() -> void:
	get_tree().quit()
