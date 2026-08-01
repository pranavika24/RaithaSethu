from __future__ import annotations

from services.ai_service import generate_ai_chat_response


def generate_chat_response(message: str) -> str:
    return generate_ai_chat_response(message)
