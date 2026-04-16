extends Node

const IP_ADRRES: String = "localhost"
const PORT: int = 25566

var peer: ENetMultiplayerPeer

func start_server() -> void:
	peer = ENetMultiplayerPeer.new()
	peer.create_server(PORT)
	multiplayer.multiplayer_peer = peer
	
func start_client() -> void:
	peer = ENetMultiplayerPeer.new()
	peer.create_client(IP_ADRRES, PORT)
	multiplayer.multiplayer_peer = peer
 
