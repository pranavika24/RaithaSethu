from flask import Blueprint, jsonify, request
from services.blockchain_service import get_transaction_history

customer_bp = Blueprint('customer', __name__)

@customer_bp.route('/marketplace', methods=['GET'])
def marketplace():
    return jsonify({'crops': [{'id': 'crop-001', 'name': 'Organic Tomatoes', 'pricePerKg': 84.5, 'variety': 'Roma'}]})

@customer_bp.route('/bid', methods=['POST'])
def bid():
    payload = request.json or {}
    return jsonify({'message': 'Bid placed successfully', 'data': payload}), 201

@customer_bp.route('/blockchain', methods=['GET'])
def blockchain_history():
    return jsonify({'transactions': get_transaction_history()})
