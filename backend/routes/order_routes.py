from flask import Blueprint, jsonify

order_bp = Blueprint('order', __name__)


@order_bp.route('/list', methods=['GET'])
def list_orders():
    return jsonify({'orders': [
        {
            'id': 'order-001',
            'status': 'pending',
            'amount': 3420.0,
            'deliveryStatus': 'packed',
            'paymentStatus': 'held',
            'trackingNumber': 'RTS-1001',
            'timeline': ['Order placed', 'Payment secured', 'Farmer packaged produce'],
        },
        {
            'id': 'order-002',
            'status': 'completed',
            'amount': 1200.0,
            'deliveryStatus': 'delivered',
            'paymentStatus': 'released',
            'trackingNumber': 'RTS-1002',
            'timeline': ['Order placed', 'Delivered to customer'],
        },
    ]})
