from __future__ import annotations

from typing import Any


def analyze_crop(payload: dict[str, Any]) -> dict[str, Any]:
    crop_name = str(payload.get('name', 'crop')).strip() or 'crop'
    price = float(payload.get('pricePerKg', 0) or payload.get('price_per_kg', 0) or 0)
    quantity = float(payload.get('quantityAvailable', 0) or payload.get('quantity_available', 0) or 0)

    quality_score = 82
    if price > 80:
        quality_score += 5
    if quantity > 50:
        quality_score += 4

    recommendation = (
        f"{crop_name.title()} is well-positioned for market pricing. "
        f"Recommend a premium listing and schedule harvest within 3-5 days."
    )

    return {
        'recommendation': recommendation,
        'qualityScore': int(min(quality_score, 99)),
        'yieldEstimate': f"{max(int(quantity * 0.8), 120)} kg",
    }


def generate_ai_chat_response(message: str) -> str:
    cleaned = message.strip().lower()
    if 'price' in cleaned:
        return 'Pricing guidance: keep your listing competitive by matching local market rates and highlighting freshness.'
    if 'disease' in cleaned or 'pest' in cleaned:
        return 'Inspect the crop early, isolate affected batches, and contact the agronomy desk for treatment guidance.'
    return 'Raitha Sethu AI is monitoring your crop and auction activity. Ask about pricing, disease checks, or order updates.'
