from flask import Blueprint, jsonify

auction_bp = Blueprint('auction', __name__)

@auction_bp.route('/live', methods=['GET'])
def live_auctions():
    return jsonify({'auctions': [{'id': 'auc-001', 'crop': 'Tomatoes', 'highestBid': 88.0, 'timeLeft': '3h'}]})
