import mysql.connector

def get_db_connection():
    return mysql.connector.connect(
        host="localhost",
        user="root",
        password="",    # ton mot de passe MySQL
        database="campusguide"  # crée cette DB si elle n'existe pas
    )
