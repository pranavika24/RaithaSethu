from __future__ import annotations

import hashlib
from datetime import datetime, timedelta


def _build_block_hash(previous_hash: str, payload: str) -> str:
    return hashlib.sha256(f'{previous_hash}:{payload}'.encode('utf-8')).hexdigest()


def get_transaction_history() -> list[dict]:
    return [
        {
            'id': 'txn-001',
            'hash': _build_block_hash('genesis', 'escrow-release-order-001'),
            'blockId': 'block-001',
            'previousHash': 'genesis',
            'relatedOrderId': 'order-001',
            'description': 'Escrow release verified',
            'timestamp': (datetime.utcnow() - timedelta(days=1)).strftime('%Y-%m-%dT%H:%M:%SZ'),
            'verified': True,
        },
        {
            'id': 'txn-002',
            'hash': _build_block_hash('block-001', 'auction-settlement-order-002'),
            'blockId': 'block-002',
            'previousHash': 'block-001',
            'relatedOrderId': 'order-002',
            'description': 'Bid settlement recorded on-chain',
            'timestamp': (datetime.utcnow() - timedelta(hours=6)).strftime('%Y-%m-%dT%H:%M:%SZ'),
            'verified': True,
        },
    ]


def verify_hash(hash_value: str) -> bool:
    if not hash_value:
        return False
    return len(hash_value) == 64 and all(c in '0123456789abcdef' for c in hash_value)
