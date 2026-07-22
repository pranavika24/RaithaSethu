from flask import Blueprint, jsonify, request
from flask_jwt_extended import create_access_token
from datetime import timedelta

auth_bp = Blueprint('auth', __name__)

@auth_bp.route('/login', methods=['POST'])
def login():
    payload = request.json or {}
    email = payload.get('email')
    password = payload.get('password')
    if not email or not password:
        return jsonify({'error': 'Email and password are required.'}), 400

    access_token = create_access_token(identity=email, expires_delta=timedelta(hours=6))
    return jsonify({'access_token': access_token, 'user': {'id': 'user-123', 'name': 'Priya Farmowner', 'email': email, 'role': 'farmer', 'avatar_url': ''}})

@auth_bp.route('/signup', methods=['POST'])
def signup():
    payload = request.json or {}
    return jsonify({'message': 'Signup endpoint placeholder', 'data': payload}), 201

@auth_bp.route('/forgot-password', methods=['POST'])
def forgot_password():
    return jsonify({'message': 'Password reset link sent to registered email.'}), 200

@auth_bp.route('/verify-otp', methods=['POST'])
def verify_otp():
    return jsonify({'message': 'OTP verified successfully.'}), 200
