extends SceneTree
## Editor import smoke test. Run via the platform launcher from a Git checkout.

const BUILD := "6b1d9928d"
var checkout := ProjectSettings.globalize_path("res://").path_join("..").simplify_path()


func _initialize() -> void:
	var temp := DirAccess.create_temp("godot-check-")
	if temp == null:
		printerr("Could not create a temporary directory.")
		quit(1)
		return
	var problem := check_import(temp.get_current_dir())
	if not problem.is_empty():
		printerr(problem)
		quit(1)
		return
	print("Clean Godot 4.8 import passed (editor plugins disabled).")
	quit(0)


func check_import(temp: String) -> String:
	var version := Engine.get_version_info()
	if not version.hash.begins_with(BUILD):
		return "Expected Godot 4.8 stable (%s). Check GODOT_BIN." % BUILD

	var output := []
	var args := [
		"-C", checkout, "-c", "core.quotepath=false", "ls-files",
		"--cached", "--others", "--exclude-standard",
	]
	if OS.execute("git", args, output, true) != 0:
		return "Git could not list the checkout. " + "".join(output)
	var project := temp.path_join("project")
	var paths: Dictionary[String, String] = {}
	for relative in "".join(output).replace("\r", "").split("\n", false):
		if relative.begins_with('"'):
			return "Rename the path with an unsupported character: " + relative
		var source := checkout.path_join(relative)
		if not FileAccess.file_exists(source):
			continue  # Tracked file deleted locally.
		# Detect a Windows checkout collision even when running on Linux.
		var folded := relative.to_lower()
		if paths.has(folded) and paths[folded] != relative:
			return "Paths differ only by case: %s and %s" % [paths[folded], relative]
		paths[folded] = relative
		var target := project.path_join(relative)
		if DirAccess.make_dir_recursive_absolute(target.get_base_dir()) != OK:
			return "Cannot create directory for " + relative
		if DirAccess.copy_absolute(source, target) != OK:
			return "Cannot copy " + relative

	var plugin := ConfigFile.new()
	if plugin.load(project.path_join("addons/yhde/plugin.cfg")) != OK \
			or plugin.get_value("plugin", "version", "") != "0.7.7":
		return "Expected the bundled YHDE 0.7.7 add-on."

	# Only the child editor sees this temporary profile. It cannot rejoin a live room.
	for key in ["HOME", "XDG_DATA_HOME", "XDG_CONFIG_HOME", "XDG_CACHE_HOME", "APPDATA"]:
		var folder := temp.path_join(key)
		if DirAccess.make_dir_recursive_absolute(folder) != OK:
			return "Cannot isolate " + key
		OS.set_environment(key, folder)
	output.clear()
	var flags := ["--headless", "--recovery-mode", "--import", "--path", project]
	var status := OS.execute(OS.get_executable_path(), flags, output, true)
	var log_text := "".join(output)
	var uid_cache := project.path_join(".godot/uid_cache.bin")
	if status != 0 or "ERROR:" in log_text or not FileAccess.file_exists(uid_cache):
		return "Import failed (exit %d)\n%s" % [status, log_text]
	return check_sidecars(project, "")


func check_sidecars(project: String, relative: String) -> String:
	var folder := project.path_join(relative)
	for name in DirAccess.get_files_at(folder):
		if name.get_extension() in ["uid", "import"]:
			var source := checkout.path_join(relative).path_join(name)
			var imported := folder.path_join(name)
			if not FileAccess.file_exists(source) or FileAccess.get_sha256(source) != FileAccess.get_sha256(imported):
				return "Reimport locally and review generated changes to " + source
	for child in DirAccess.get_directories_at(folder):
		if child != ".godot":
			var problem := check_sidecars(project, relative.path_join(child))
			if not problem.is_empty():
				return problem
	return ""
