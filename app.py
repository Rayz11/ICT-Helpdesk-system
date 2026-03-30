import os
import logging
from flask import Flask
from flask_sqlalchemy import SQLAlchemy
from flask_login import LoginManager
from sqlalchemy.orm import DeclarativeBase
from werkzeug.middleware.proxy_fix import ProxyFix
from dotenv import load_dotenv

load_dotenv()

# Configure logging
logging.basicConfig(level=logging.DEBUG)

from flask_sqlalchemy import SQLAlchemy

db=SQLAlchemy()
login_manager = LoginManager()

# Create the app
app = Flask(__name__)
app.secret_key = "b7f4e2c1-HelpTicketSystem-2025-SecretKey-9a8d6"  # Secure random secret key
app.wsgi_app = ProxyFix(app.wsgi_app, x_proto=1, x_host=1)

# Configure the database
app.config["SQLALCHEMY_DATABASE_URI"] = 'mysql+pymysql://root:@localhost/helpdesk_db'

app.config["SQLALCHEMY_ENGINE_OPTIONS"] = {
    "pool_recycle": 300,
    "pool_pre_ping": True
}

app.config['SQLALCHEMY_TRACK_MODIFICATIONS'] = False
# Configure uploads
app.config['UPLOAD_FOLDER'] = 'uploads'
app.config['MAX_CONTENT_LENGTH'] = 16 * 1024 * 1024  # 16MB max file size

# Configure mail (disabled)
# app.config['MAIL_SERVER'] = 'smtp.gmail.com'
# app.config['MAIL_PORT'] = 587
# app.config['MAIL_USE_TLS'] = True
# app.config['MAIL_USERNAME'] = os.environ.get('MAIL_USERNAME', 'kennedykioko435@gmail.com')
# app.config['MAIL_PASSWORD'] = os.environ.get('MAIL_PASSWORD', 'gbym aguo nhje hmaw')   
# app.config['MAIL_DEFAULT_SENDER'] = os.environ.get('MAIL_DEFAULT_SENDER', 'kennedykioko435@gmail.com')

# Initialize extensions
db.init_app(app)
login_manager.init_app(app)
# mail.init_app(app)  # disabled

# Configure login manager
login_manager.login_view = 'login'
login_manager.login_message = 'Please log in to access this page.'
login_manager.login_message_category = 'info'

@login_manager.user_loader
def load_user(user_id):
    from models import User
    return User.query.get(int(user_id))

# Create upload directory
os.makedirs(app.config['UPLOAD_FOLDER'], exist_ok=True)

# Enable debug mode
app.debug = True

# Import routes
import routes

from app import app, db
import models  # <-- This ensures all models are registered
with app.app_context():
    db.create_all()
