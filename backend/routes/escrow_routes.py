from flask import Blueprint, jsonify, request
from services.escrow_service import hold_payment, release_payment, refund_payment

escrow_bp = Blueprint('escrow', __name__)

@escrow_bp.route('/hold', methods=['POST'])
def hold():
    payload = request.json or {}
    order_id = payload.get('orderId')
    amount = payload.get('amount', 0.0)
    return jsonify(hold_payment(order_id, amount))

@escrow_bp.route('/release', methods=['POST'])
def release():
    payload = request.json or {}
    order_id = payload.get('orderId')
    return jsonify(release_payment(order_id))

@escrow_bp.route('/refund', methods=['POST'])
def refund():
    payload = request.json or {}
    order_id = payload.get('orderId')
    return jsonify(refund_payment(order_id))
