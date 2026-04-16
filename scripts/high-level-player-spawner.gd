extends MultiplayerSpawner

# PackedScene (Scene) representing player
@export var network_player: PackedScene

func _ready() -> void:
	multiplayer.peer_connected.connect(spawn_player)
	
func spawn_player(id: int) -> void:
	if !multiplayer.is_server(): return
	print_debug(id)
	
	# Server only
	var player: Node = network_player.instantiate()
	# IDs are sinchronized throw multplayer spawner
	# and help to refeers later in development/game passing authority
	player.name = str(id)
	
	# spawn_path is a node of MultiplayerSpawner
	# Basically each player is added as child of MultiplayerSpawner node
	get_node(spawn_path).call_deferred("add_child", player)
