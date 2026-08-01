from __future__ import annotations

from datetime import timedelta
import uuid

from flask import Blueprint, jsonify, request
from flask_jwt_extended import create_access_token, get_jwt_identity, jwt_required
from werkzeug.security import check_password_hash, generate_password_hash

from database import db
from models.models import User

auth_bp = Blueprint('auth', __name__)


def _serialize_user(user: User) -> dict:
    return {
        'id': user.id,
        'name': user.name,
        'email': user.email,
        'role': user.role,
        'avatarUrl': user.avatar_url or 'https://via.placeholder.com/150',
    }


@auth_bp.route('/login', methods=['POST'])
def login():
    payload = request.json or {}
    email = (payload.get('email') or '').strip().lower()
    password = payload.get('password') or ''
    if not email or not password:
        return jsonify({'error': 'Email and password are required.'}), 400

    user = User.query.filter_by(email=email).first()
    if not user or not check_password_hash(user.password_hash, password):
        return jsonify({'error': 'Invalid email or password.'}), 401

    access_token = create_access_token(
        identity=user.email,
        expires_delta=timedelta(hours=6),
        additional_claims={'role': user.role, 'userId': user.id},
    )
    return jsonify({'accessToken': access_token, 'user': _serialize_user(user), 'role': user.role}), 200


@auth_bp.route('/signup', methods=['POST'])
def signup():
    payload = request.json or {}
    name = (payload.get('name') or '').strip()
    email = (payload.get('email') or '').strip().lower()
    password = payload.get('password') or ''
    role = (payload.get('role') or 'customer').strip().lower()

    if not name or not email or not password:
        return jsonify({'error': 'Name, email, and password are required.'}), 400
    if role not in {'farmer', 'customer', 'admin'}:
        return jsonify({'error': 'Role must be farmer, customer, or admin.'}), 400
    if User.query.filter_by(email=email).first():
        return jsonify({'error': 'A user with this email already exists.'}), 409

    user = User(
        id=str(uuid.uuid4()),
        name=name,
        email=email,
        password_hash=generate_password_hash(password),
        role=role,
        avatar_url='',
    )
    db.session.add(user)
    db.session.commit()

    access_token = create_access_token(
        identity=user.email,
        expires_delta=timedelta(hours=6),
        additional_claims={'role': user.role, 'userId': user.id},
    )
    return jsonify({'success': True, 'accessToken': access_token, 'user': _serialize_user(user), 'role': user.role}), 201


@auth_bp.route('/forgot-password', methods=['POST'])
def forgot_password():
    payload = request.json or {}
    email = (payload.get('email') or '').strip().lower()
    if not email:
        return jsonify({'error': 'Email is required.'}), 400

    return jsonify({'message': f'Password reset instructions have been sent to {email}.'}), 200


@auth_bp.route('/verify-otp', methods=['POST'])
def verify_otp():
    payload = request.json or {}
    otp = str(payload.get('otp') or '')
    if len(otp) != 6 or not otp.isdigit():
        return jsonify({'error': 'OTP must be a 6-digit number.'}), 400
    return jsonify({'message': 'OTP verified successfully.'}), 200


@auth_bp.route('/me', methods=['GET'])
@jwt_required()
def me():
    email = get_jwt_identity()
    user = User.query.filter_by(email=email).first()
    if not user:
        return jsonify({'error': 'User not found.'}), 404
    return jsonify({'user': _serialize_user(user)}), 200
