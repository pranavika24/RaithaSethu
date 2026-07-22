
# Placeholder escrow payment service to manage holds, releases, and disputes.

def hold_payment(order_id: str, amount: float) -> dict:
    return {'orderId': order_id, 'status': 'held', 'amount': amount}


def release_payment(order_id: str) -> dict:
    return {'orderId': order_id, 'status': 'released'}


def refund_payment(order_id: str) -> dict:
    return {'orderId': order_id, 'status': 'refunded'}
