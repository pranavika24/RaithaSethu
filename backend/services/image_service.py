from __future__ import annotations

from pathlib import Path


def upload_image(file_data: bytes, filename: str) -> str:
    safe_name = Path(filename).name.replace(' ', '_')
    return f'https://cdn.raithasethu.dev/uploads/{safe_name}'
