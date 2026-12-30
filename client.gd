
extends Node

const SERVER_PORT: int = 2456
var SERVER_IP: String = "127.0.0.1"

var client_peer: ENetMultiplayerPeer


func _ready() -> void:
	multiplayer.connected_to_server.connect(_connection_success)
	multiplayer.connection_failed.connect(_connection_failed)
	multiplayer.server_disconnected.connect(_server_disconnected)

	connect_to_server()


func connect_to_server() -> void:
	client_peer = ENetMultiplayerPeer.new()

	var error := client_peer.create_client(
		SERVER_IP,
		SERVER_PORT
	)

	if error != OK:
		print("CONNECTION ERROR: ", error)
		return

	multiplayer.multiplayer_peer = client_peer
	print("CONNECTING TO SERVER...")


func _connection_success() -> void:
	print("CONNECTED TO ALI GAME SERVER!")


func _connection_failed() -> void:
	print("FAILED TO CONNECT!")


func _server_disconnected() -> void:
	print("SERVER DISCONNECTED!")
