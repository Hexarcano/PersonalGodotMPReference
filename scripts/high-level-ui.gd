extends Control

# Check "Project/Project Settings/Globals" for define autoload

func _on_server_pressed() -> void:
	HighLevelNetworkHandler.start_server()


func _on_client_pressed() -> void:
	HighLevelNetworkHandler.start_client()
