
extends SceneTree

const PORT: int = 2456
const MAX_PLAYERS: int = 8

var server_peer: ENetMultiplayerPeer


func _initialize() -> void:
	print("==============================")
	print("       ALI GAME SERVER")
	print("          VERSION 2")
	print("==============================")
	print("Starting server...")

	server_peer = ENetMultiplayerPeer.new()

	var error := server_peer.create_server(PORT, MAX_PLAYERS)

	if error != OK:
		print("SERVER ERROR: ", error)
		quit()
		return

	multiplayer.multiplayer_peer = server_peer

	multiplayer.peer_connected.connect(_player_joined)
	multiplayer.peer_disconnected.connect(_player_left)

	print("==============================")
	print("SERVER ONLINE!")
	print("PORT: ", PORT)
	print("MAX PLAYERS: ", MAX_PLAYERS)
	print("PROTOCOL: ENet / UDP")
	print("==============================")


func _player_joined(id: int) -> void:
	print("PLAYER JOINED: ", id)


func _player_left(id: int) -> void:
	print("PLAYER LEFT: ", id)


func _finalize() -> void:
	print("ALI GAME SERVER STOPPED")
