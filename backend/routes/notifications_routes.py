from flask import Blueprint, jsonify

notifications_bp = Blueprint('notifications', __name__)

@notifications_bp.route('/list', methods=['GET'])
def list_notifications():
    return jsonify({'notifications': [{'id': 'notif-001', 'message': 'Escrow released for order #1001', 'read': False}, {'id': 'notif-002', 'message': 'New bid placed on Tomatoes auction', 'read': True}]})
