extends TextureButton
## One-click demo entry: loads the .drtrial bundled into the export
## (res://demo/), so phones can start without the native file picker.

const DEMO_PATH := "res://demo/996-demo.drtrial"


func _on_pressed() -> void:
	if not _is_valid_trial(DEMO_PATH):
		MobileToast.show_message(get_tree().root, "Demo trial missing from this build.", true)
		return
	TrialLoader.set_meta("pending_trial_path", DEMO_PATH)
	get_tree().change_scene_to_file("res://scenes/ui/loading_screen.tscn")


func _is_valid_trial(path: String) -> bool:
	if not FileAccess.file_exists(path):
		push_error("Demo trial missing: %s" % path)
		return false
	var reader := ZIPReader.new()
	var err := reader.open(path)
	if err != OK:
		push_error("ZIPReader.open failed for %s: %s" % [path, error_string(err)])
		return false
	var has_trial_json := false
	for f in reader.get_files():
		if f.ends_with("trial.json"):
			has_trial_json = true
			break
	reader.close()
	return has_trial_json
