from __future__ import annotations

from flask import Blueprint, jsonify, request

from services.chat_service import generate_chat_response

chat_bp = Blueprint('chat', __name__)


@chat_bp.route('/message', methods=['POST'])
def message():
    payload = request.json or {}
    user_message = str(payload.get('message', '')).strip()
    if not user_message:
        return jsonify({'error': 'A message is required.'}), 400
    return jsonify({'message': user_message, 'response': generate_chat_response(user_message)})
