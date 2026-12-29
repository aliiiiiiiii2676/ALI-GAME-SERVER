
extends SceneTree

const PORT = 2456
const MAX_PLAYERS = 8

func _initialize():
    print("======================")
    print("ALI GAME SERVER V1")
    print("Starting server...")

    var peer = ENetMultiplayerPeer.new()
    var error = peer.create_server(PORT, MAX_PLAYERS)

    if error != OK:
        print("SERVER ERROR: ", error)
        quit()
        return

    multiplayer.multiplayer_peer = peer

    multiplayer.peer_connected.connect(player_joined)
    multiplayer.peer_disconnected.connect(player_left)

    print("SERVER ONLINE!")
    print("PORT: ", PORT)
    print("MAX PLAYERS: ", MAX_PLAYERS)

func player_joined(id):
    print("PLAYER JOINED: ", id)

func player_left(id):
    print("PLAYER LEFT: ", id)
