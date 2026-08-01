from __future__ import annotations

from datetime import datetime


def hold_payment(order_id: str, amount: float) -> dict:
    return {
        'orderId': order_id,
        'status': 'held',
        'amount': round(amount, 2),
        'timestamp': datetime.utcnow().strftime('%Y-%m-%dT%H:%M:%SZ'),
        'message': 'Payment is now secured in escrow until delivery is confirmed.',
    }


def release_payment(order_id: str) -> dict:
    return {
        'orderId': order_id,
        'status': 'released',
        'message': 'Funds released to the farmer.',
        'timestamp': datetime.utcnow().strftime('%Y-%m-%dT%H:%M:%SZ'),
    }


def refund_payment(order_id: str) -> dict:
    return {
        'orderId': order_id,
        'status': 'refunded',
        'message': 'Funds returned to the customer.',
        'timestamp': datetime.utcnow().strftime('%Y-%m-%dT%H:%M:%SZ'),
    }
