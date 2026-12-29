
extends Node

const SERVER_IP = "127.0.0.1"
const SERVER_PORT = 2456

func _ready():
    connect_to_server()

func connect_to_server():
    var peer = ENetMultiplayerPeer.new()

    var error = peer.create_client(
        SERVER_IP,
        SERVER_PORT
    )

    if error != OK:
        print("CONNECTION ERROR: ", error)
        return

    multiplayer.multiplayer_peer = peer

    multiplayer.connected_to_server.connect(
        connection_success
    )

    multiplayer.connection_failed.connect(
        connection_failed
    )

func connection_success():
    print("CONNECTED TO ALI GAME SERVER!")

func connection_failed():
    print("FAILED TO CONNECT!")
