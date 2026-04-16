# Godot 4 Multiplayer Reference

Educational reference implementation demonstrating Godot 4's high-level multiplayer networking. This is not a game, but a working example designed to help understand the fundamentals of multiplayer game development in Godot.

> **Note:** Scripts include inline comments explaining why or what it does.

> **Note:** [IcyEngine](https://www.youtube.com/watch?v=YnfsyZJRsL8&t=184s) is the real owner. I just copied to learn how Multiplayer works.

## Documentation Reference

- [High-level multiplayer](https://docs.godotengine.org/en/stable/tutorials/networking/high_level_multiplayer.html)
- [Using ENetMultiplayerPeer](https://docs.godotengine.org/en/stable/classes/class_enetmultiplayerpeer.html)
- [MultiplayerSpawner](https://docs.godotengine.org/en/stable/classes/class_multiplayerspawner.html)
- [MultiplayerSynchronizer](https://docs.godotengine.org/en/stable/classes/class_multiplayersynchronizer.html)
- [Setting network authority](https://docs.godotengine.org/en/stable/tutorials/networking/high_level_multiplayer.html#setting-network-authority)

## Key Concepts

### 1. Connection Management (ENet)

`HighLevelNetworkHandler.gd` demonstrates how to create server/client connections using ENetMultiplayerPeer.

```gdscript
# Server
peer.create_server(PORT)

# Client
peer.create_client(IP_ADDRESS, PORT)
```

See: [ENetMultiplayerPeer](https://docs.godotengine.org/en/stable/classes/class_enetmultiplayerpeer.html)

---

### 2. Automatic Player Spawning (MultiplayerSpawner)

`HighLevelPlayerSpawner.gd` shows how to automatically spawn a player scene for each connected peer using MultiplayerSpawner.

```gdscript
# Connect to peer events
multiplayer.peer_connected.connect(spawn_player)

# Spawn scene - IDs are synchronized automatically
player.name = str(id)
```

See: [MultiplayerSpawner](https://docs.godotengine.org/en/stable/classes/class_multiplayerspawner.html)

---

### 3. Authority & Replication (MultiplayerSynchronizer)

`high_level_network_player.gd` demonstrates:
- Setting authority based on peer ID
- Replicating properties across network

```gdscript
# Set this node's authority to the peer ID
set_multiplayer_authority(name.to_int())

# Only move if this is the local player
if !is_multiplayer_authority(): return
```

See: [MultiplayerSynchronizer](https://docs.godotengine.org/en/stable/classes/class_multiplayersynchronizer.html)

---

## How to Test

1. Open the project in Godot 4.6
2. Press **Server** on one instance
3. Press **Client** on another instance (connects to localhost)
4. Use arrow keys or WASD to move your player

Each connected player controls their own character.

## Project Structure

```
scripts/
├── high-level-network-handler.gd   # ENet connection setup
├── high-level-player-spawner.gd    # Auto-spawn on peer connect
├── high-level-network-player.gd    # Authority & movement
└── high-level-ui.gd                # Server/Client buttons

scenes/
├── high_level_example.tscn         # Main scene
├── high_level_network_player.tscn  # Player prefab with sync config
└── ui.tscn                         # UI
```

## Understanding the Flow

```
┌────────────────┐          ┌────────────────┐
│   Server       │◄────────►│     Client     │
│                │  ENet    │                │
│ HighLevel-     │  Peer    │ HighLevel-     │
│ NetworkHandler │          │ NetworkHandler │
└────────────────┘          └────────────────┘
        │                           │
        ▼                           ▼
┌─────────────┐             ┌─────────────┐
│ Multiplayer │  spawn      │             │
│ Spawner     │────────────►│ Player ID   │
└─────────────┘             └─────────────┘
        │
        ▼
┌─────────────┐
│ Multiplayer │
│ Synchronizer│──────► Replicate position
└─────────────┘
```
