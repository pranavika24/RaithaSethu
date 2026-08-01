from flask import Blueprint, jsonify

auction_bp = Blueprint('auction', __name__)


@auction_bp.route('/live', methods=['GET'])
def live_auctions():
    return jsonify({'auctions': [
        {
            'id': 'auc-001',
            'crop': 'Tomatoes',
            'highestBid': 88.0,
            'timeLeft': '3h',
            'status': 'active',
            'highestBidder': 'Ravi Buyer',
            'history': ['₹80', '₹84', '₹88'],
        },
        {
            'id': 'auc-002',
            'crop': 'Green Chillies',
            'highestBid': 48.5,
            'timeLeft': '1h',
            'status': 'active',
            'highestBidder': 'Mina',
            'history': ['₹42', '₹46', '₹48.5'],
        },
    ]})
