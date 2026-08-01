from __future__ import annotations

import uuid

from flask import Blueprint, jsonify, request

from database import db
from models.models import Crop
from services.ai_service import analyze_crop

farmer_bp = Blueprint('farmer', __name__)


@farmer_bp.route('/dashboard', methods=['GET'])
def farmer_dashboard():
    crop_count = Crop.query.count()
    return jsonify({
        'message': 'Farmer dashboard ready',
        'stats': {
            'activeAuctions': max(1, crop_count),
            'walletBalance': 4820.0 + (crop_count * 120),
            'cropsListed': crop_count,
        },
    })


@farmer_bp.route('/upload-crop', methods=['POST'])
def upload_crop():
    payload = request.json or {}
    name = (payload.get('name') or '').strip()
    variety = (payload.get('variety') or '').strip()
    price_per_kg = float(payload.get('pricePerKg', payload.get('price_per_kg', 0)) or 0)
    quantity_available = float(payload.get('quantityAvailable', payload.get('quantity_available', 0)) or 0)
    latitude = payload.get('latitude')
    longitude = payload.get('longitude')
    image_url = payload.get('imageUrl', '')
    quality_score = int(payload.get('qualityScore', 0) or 0)
    disease_detected = payload.get('diseaseDetected', 'none')
    estimated_market_price = float(payload.get('estimatedMarketPrice', 0) or 0)
    ai_recommendation = payload.get('recommendation', '')

    if not name or not variety or price_per_kg <= 0:
        return jsonify({'error': 'Crop name, variety, and price are required.'}), 400

    crop = Crop(
        id=str(uuid.uuid4()),
        name=name,
        variety=variety,
        price_per_kg=price_per_kg,
        farmer_id=payload.get('farmerId') or 'demo-farmer',
        image_url=image_url,
        latitude=float(latitude) if latitude is not None else None,
        longitude=float(longitude) if longitude is not None else None,
        quality_score=quality_score,
        disease_detected=disease_detected,
        estimated_market_price=estimated_market_price,
        ai_recommendation=ai_recommendation,
    )
    db.session.add(crop)
    db.session.commit()

    return jsonify({'success': True, 'crop': {
        'id': crop.id,
        'name': crop.name,
        'variety': crop.variety,
        'pricePerKg': crop.price_per_kg,
        'farmerId': crop.farmer_id,
        'imageUrl': crop.image_url,
        'latitude': crop.latitude,
        'longitude': crop.longitude,
        'qualityScore': crop.quality_score,
        'diseaseDetected': crop.disease_detected,
        'estimatedMarketPrice': crop.estimated_market_price,
        'recommendation': crop.ai_recommendation,
    }, 'analysis': analyze_crop(payload)}), 201


@farmer_bp.route('/auction', methods=['GET'])
def auctions():
    crops = Crop.query.order_by(Crop.created_at.desc()).limit(3).all()
    return jsonify({'active': [
        {'auctionId': crop.id, 'cropName': crop.name, 'currentBid': round(crop.price_per_kg + 5, 2)}
        for crop in crops
    ]})
