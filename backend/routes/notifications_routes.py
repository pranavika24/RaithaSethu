from __future__ import annotations

from flask import Blueprint, jsonify

notifications_bp = Blueprint('notifications', __name__)


@notifications_bp.route('/list', methods=['GET'])
def list_notifications():
    return jsonify({'notifications': [
        {'id': 'notif-001', 'message': 'Escrow released for order #1001', 'read': False, 'type': 'payment'},
        {'id': 'notif-002', 'message': 'New bid placed on Tomatoes auction', 'read': True, 'type': 'auction'},
        {'id': 'notif-003', 'message': 'Your crop listing has been approved', 'read': False, 'type': 'order'},
    ]})
