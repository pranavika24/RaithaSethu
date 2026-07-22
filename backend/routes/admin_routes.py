from flask import Blueprint, jsonify

admin_bp = Blueprint('admin', __name__)

@admin_bp.route('/dashboard', methods=['GET'])
def admin_dashboard():
    return jsonify({'summary': {'farmers': 120, 'customers': 340, 'orders': 480, 'disputes': 8}})

@admin_bp.route('/reports', methods=['GET'])
def reports():
    return jsonify({'reports': [{'title': 'Monthly Revenue', 'value': '₹ 1.2M'}, {'title': 'Escrow Release Rate', 'value': '94%'}]})
