from __future__ import annotations

from flask import Blueprint, jsonify

from models.models import Crop, Order, User

admin_bp = Blueprint('admin', __name__)


@admin_bp.route('/dashboard', methods=['GET'])
def admin_dashboard():
    farmers = User.query.filter_by(role='farmer').count()
    customers = User.query.filter_by(role='customer').count()
    orders = Order.query.count()
    crops = Crop.query.count()
    return jsonify({'summary': {
        'farmers': farmers,
        'customers': customers,
        'orders': orders,
        'disputes': max(1, orders // 10),
        'crops': crops,
    }})


@admin_bp.route('/reports', methods=['GET'])
def reports():
    return jsonify({'reports': [
        {'title': 'Monthly Revenue', 'value': '₹ 1.2M'},
        {'title': 'Escrow Release Rate', 'value': '94%'},
        {'title': 'Active Crops', 'value': str(Crop.query.count())},
    ]})
