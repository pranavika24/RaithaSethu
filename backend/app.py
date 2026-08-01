from __future__ import annotations

from flask import Flask
from flask_cors import CORS
from flask_jwt_extended import JWTManager

from database import db
from models.models import Crop, User
from routes.auth_routes import auth_bp
from routes.farmer_routes import farmer_bp
from routes.customer_routes import customer_bp
from routes.admin_routes import admin_bp
from routes.auction_routes import auction_bp
from routes.order_routes import order_bp
from routes.escrow_routes import escrow_bp
from routes.blockchain_routes import blockchain_bp
from routes.notifications_routes import notifications_bp
from routes.chat_routes import chat_bp
from services.socket_service import init_socketio

# Initialize Flask application for Raitha Sethu backend.
app = Flask(__name__)
app.config.from_object('config.Config')
CORS(app)
jwt = JWTManager(app)
db.init_app(app)

app.register_blueprint(auth_bp, url_prefix='/api/auth')
app.register_blueprint(farmer_bp, url_prefix='/api/farmer')
app.register_blueprint(customer_bp, url_prefix='/api/customer')
app.register_blueprint(admin_bp, url_prefix='/api/admin')
app.register_blueprint(auction_bp, url_prefix='/api/auction')
app.register_blueprint(order_bp, url_prefix='/api/orders')
app.register_blueprint(escrow_bp, url_prefix='/api/escrow')
app.register_blueprint(blockchain_bp, url_prefix='/api/blockchain')
app.register_blueprint(notifications_bp, url_prefix='/api/notifications')
app.register_blueprint(chat_bp, url_prefix='/api/chat')

socketio = init_socketio(app)


def seed_demo_data() -> None:
    if User.query.filter_by(email='priya@raithasethu.dev').first():
        return
    farmer = User(
        id='demo-farmer',
        name='Priya Farmowner',
        email='priya@raithasethu.dev',
        password_hash='demo-hash',
        role='farmer',
        avatar_url='https://via.placeholder.com/150',
    )
    customer = User(
        id='demo-customer',
        name='Ravi Buyer',
        email='ravi@raithasethu.dev',
        password_hash='demo-hash',
        role='customer',
        avatar_url='https://via.placeholder.com/150',
    )
    db.session.add_all([farmer, customer])
    db.session.flush()

    crop = Crop(
        id='demo-crop-001',
        name='Organic Tomatoes',
        variety='Roma',
        price_per_kg=84.5,
        farmer_id=farmer.id,
        image_url='https://via.placeholder.com/240',
    )
    db.session.add(crop)
    db.session.commit()


with app.app_context():
    db.drop_all()
    db.create_all()
    seed_demo_data()


if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=True)
