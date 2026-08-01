from __future__ import annotations

from flask import Blueprint, jsonify, request

from services.blockchain_service import get_transaction_history, verify_hash

blockchain_bp = Blueprint('blockchain', __name__)


@blockchain_bp.route('/history', methods=['GET'])
def history():
    return jsonify({'transactions': get_transaction_history()})


@blockchain_bp.route('/verify', methods=['POST'])
def verify():
    payload = request.json or {}
    hash_value = payload.get('hash')
    return jsonify({'hash': hash_value, 'verified': verify_hash(hash_value)})
