from flask_socketio import SocketIO

# Initialize Socket.IO for real-time auction and marketplace events.

def init_socketio(app):
    socketio = SocketIO(app, cors_allowed_origins='*')

    @socketio.on('connect')
    def handle_connect():
        print('Client connected')

    @socketio.on('disconnect')
    def handle_disconnect():
        print('Client disconnected')

    return socketio
