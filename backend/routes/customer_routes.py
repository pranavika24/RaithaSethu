from __future__ import annotations

from flask import Blueprint, jsonify, request

from models.models import Crop
from services.blockchain_service import get_transaction_history

customer_bp = Blueprint('customer', __name__)


@customer_bp.route('/marketplace', methods=['GET'])
def marketplace():
    crops = Crop.query.order_by(Crop.created_at.desc()).all()
    return jsonify({'crops': [{
        'id': crop.id,
        'name': crop.name,
        'variety': crop.variety,
        'pricePerKg': crop.price_per_kg,
        'farmerId': crop.farmer_id,
        'imageUrl': crop.image_url,
    } for crop in crops]})


@customer_bp.route('/bid', methods=['POST'])
def bid():
    payload = request.json or {}
    crop_id = payload.get('cropId') or payload.get('crop_id')
    amount = float(payload.get('amount', 0) or 0)
    if not crop_id or amount <= 0:
        return jsonify({'error': 'A valid crop id and bid amount are required.'}), 400
    return jsonify({'message': 'Bid placed successfully', 'data': {'cropId': crop_id, 'amount': round(amount, 2)}}), 201


@customer_bp.route('/blockchain', methods=['GET'])
def blockchain_history():
    return jsonify({'transactions': get_transaction_history()})
