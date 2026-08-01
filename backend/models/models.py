from datetime import datetime

from database import db


class User(db.Model):
    __tablename__ = 'users'
    id = db.Column(db.String(36), primary_key=True)
    name = db.Column(db.String(120), nullable=False)
    email = db.Column(db.String(120), unique=True, nullable=False)
    password_hash = db.Column(db.String(256), nullable=False)
    role = db.Column(db.String(32), nullable=False)
    avatar_url = db.Column(db.String(256))
    wallet_balance = db.Column(db.Float, default=0.0)
    created_at = db.Column(db.DateTime, default=datetime.utcnow)


class Crop(db.Model):
    __tablename__ = 'crops'
    id = db.Column(db.String(36), primary_key=True)
    name = db.Column(db.String(120), nullable=False)
    variety = db.Column(db.String(80), nullable=False)
    price_per_kg = db.Column(db.Float, nullable=False)
    farmer_id = db.Column(db.String(36), db.ForeignKey('users.id'), nullable=False)
    image_url = db.Column(db.String(256))
    latitude = db.Column(db.Float)
    longitude = db.Column(db.Float)
    quality_score = db.Column(db.Integer, default=0)
    disease_detected = db.Column(db.String(128), default='none')
    estimated_market_price = db.Column(db.Float, default=0.0)
    ai_recommendation = db.Column(db.Text)
    created_at = db.Column(db.DateTime, default=datetime.utcnow)


class Order(db.Model):
    __tablename__ = 'orders'
    id = db.Column(db.String(36), primary_key=True)
    crop_id = db.Column(db.String(36), db.ForeignKey('crops.id'), nullable=False)
    customer_id = db.Column(db.String(36), db.ForeignKey('users.id'), nullable=False)
    farmer_id = db.Column(db.String(36), db.ForeignKey('users.id'), nullable=False)
    total_amount = db.Column(db.Float, nullable=False)
    status = db.Column(db.String(64), nullable=False, default='pending')
    delivery_status = db.Column(db.String(64), nullable=False, default='pending')
    payment_status = db.Column(db.String(64), nullable=False, default='pending')
    timeline = db.Column(db.Text, default='Order placed')
    tracking_number = db.Column(db.String(64))
    created_at = db.Column(db.DateTime, default=datetime.utcnow)


class EscrowTransaction(db.Model):
    __tablename__ = 'escrow_transactions'
    id = db.Column(db.String(36), primary_key=True)
    order_id = db.Column(db.String(36), db.ForeignKey('orders.id'), nullable=False)
    buyer_id = db.Column(db.String(36), db.ForeignKey('users.id'), nullable=False)
    farmer_id = db.Column(db.String(36), db.ForeignKey('users.id'), nullable=False)
    amount = db.Column(db.Float, nullable=False)
    status = db.Column(db.String(64), nullable=False, default='held')
    created_at = db.Column(db.DateTime, default=datetime.utcnow)


class BlockchainTransaction(db.Model):
    __tablename__ = 'blockchain_transactions'
    id = db.Column(db.String(36), primary_key=True)
    hash = db.Column(db.String(128), nullable=False)
    block_id = db.Column(db.String(64), nullable=False)
    previous_hash = db.Column(db.String(128), nullable=False)
    related_order_id = db.Column(db.String(36), db.ForeignKey('orders.id'), nullable=False)
    description = db.Column(db.String(256), nullable=False)
    timestamp = db.Column(db.DateTime, default=datetime.utcnow)
    verified = db.Column(db.Boolean, default=False)


class Notification(db.Model):
    __tablename__ = 'notifications'
    id = db.Column(db.String(36), primary_key=True)
    user_id = db.Column(db.String(36), db.ForeignKey('users.id'), nullable=False)
    message = db.Column(db.String(256), nullable=False)
    read = db.Column(db.Boolean, default=False)
    notification_type = db.Column(db.String(64), default='info')
    created_at = db.Column(db.DateTime, default=datetime.utcnow)


class Auction(db.Model):
    __tablename__ = 'auctions'
    id = db.Column(db.String(36), primary_key=True)
    crop_id = db.Column(db.String(36), db.ForeignKey('crops.id'), nullable=False)
    current_bid = db.Column(db.Float, nullable=False, default=0.0)
    highest_bidder_id = db.Column(db.String(36), db.ForeignKey('users.id'))
    end_time = db.Column(db.DateTime, default=datetime.utcnow)
    status = db.Column(db.String(64), nullable=False, default='active')
    winner_id = db.Column(db.String(36), db.ForeignKey('users.id'))
    history = db.Column(db.Text, default='[]')
    created_at = db.Column(db.DateTime, default=datetime.utcnow)


class Dispute(db.Model):
    __tablename__ = 'disputes'
    id = db.Column(db.String(36), primary_key=True)
    order_id = db.Column(db.String(36), db.ForeignKey('orders.id'), nullable=False)
    reason = db.Column(db.String(256), nullable=False)
    status = db.Column(db.String(64), nullable=False, default='open')
    created_at = db.Column(db.DateTime, default=datetime.utcnow)
