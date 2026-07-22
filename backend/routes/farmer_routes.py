from flask import Blueprint, jsonify, request
from services.ai_service import analyze_crop

farmer_bp = Blueprint('farmer', __name__)

@farmer_bp.route('/dashboard', methods=['GET'])
def farmer_dashboard():
    return jsonify({'message': 'Farmer dashboard placeholder', 'stats': {'activeAuctions': 2, 'walletBalance': 4820.0}})

@farmer_bp.route('/upload-crop', methods=['POST'])
def upload_crop():
    payload = request.json or {}
    analysis = analyze_crop(payload)
    return jsonify({'success': True, 'crop': payload, 'analysis': analysis}), 201

@farmer_bp.route('/auction', methods=['GET'])
def auctions():
    return jsonify({'active': [{'auctionId': 'auc-001', 'cropName': 'Tomatoes', 'currentBid': 74.0}]})
