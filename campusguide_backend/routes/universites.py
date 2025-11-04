from flask import Blueprint, jsonify
from models.database import get_db_connection

universites_bp = Blueprint('universites', __name__)

@universites_bp.route('/universites', methods=['GET'])
def get_universites():
    try:
        conn = get_db_connection()
        cursor = conn.cursor(dictionary=True)

        # récupère toutes les universités
        cursor.execute("SELECT * FROM universities")
        universites = cursor.fetchall()

        cursor.close()
        conn.close()
        return jsonify({
            "status": "success",
            "count": len(universites),
            "data": universites
        })
    except Exception as e:
        print("Erreur :", e)
        return jsonify({"status": "error", "message": str(e)}), 500
