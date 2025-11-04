from flask import Flask
from flask_cors import CORS
from routes.universites import universites_bp

app = Flask(__name__)
CORS(app)
app.config['SECRET_KEY'] = "ton_secret_key_pour_jwt"

# Register blueprint
app.register_blueprint(universites_bp)

if __name__ == '__main__':
    app.run(host="0.0.0.0", port=5000, debug=True)
