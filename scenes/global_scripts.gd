extends Node

class_name GlobalFunc

static func save_var(key: String, value, path: String = "user://save_game.cfg"):
	var config = ConfigFile.new()
	
	var err = config.load(path)
	if err != OK and err != ERR_FILE_NOT_FOUND:
		print("Error loading config for updating: ", err)
		
	config.set_value("game_data", key, value)
	
	err = config.save(path)
	if err != OK:
		print("Failed to save file!")

static func load_var(key:String, path:String = "user://save_game.cfg"):
	var config = ConfigFile.new()
	
	var err = config.load(path)
	if err != OK:
		return null
	
	return config.get_value("game_data", key, null)
