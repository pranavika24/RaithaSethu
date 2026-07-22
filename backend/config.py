import os

# Flask configuration for production-quality project.
class Config:
    SECRET_KEY = os.environ.get('SECRET_KEY', 'supersecretkey')
    # Use SQLite for development; MySQL for production
    SQLALCHEMY_DATABASE_URI = os.environ.get('DATABASE_URL', 'sqlite:///raithasethu.db')
    SQLALCHEMY_TRACK_MODIFICATIONS = False
    JWT_SECRET_KEY = os.environ.get('JWT_SECRET_KEY', 'jwtsecretkey')
