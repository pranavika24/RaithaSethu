import os


class Config:
    SECRET_KEY = os.environ.get('SECRET_KEY', 'supersecretkey')
    base_dir = os.path.abspath(os.path.join(os.path.dirname(__file__), '..'))
    default_db_path = os.path.join(base_dir, 'instance', 'raithasethu.sqlite')
    SQLALCHEMY_DATABASE_URI = os.environ.get('DATABASE_URL') or f'sqlite:///{default_db_path}'
    SQLALCHEMY_TRACK_MODIFICATIONS = False
    JWT_SECRET_KEY = os.environ.get('JWT_SECRET_KEY', 'jwtsecretkey')
