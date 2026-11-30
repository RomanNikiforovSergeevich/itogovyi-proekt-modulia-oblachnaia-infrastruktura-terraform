from fastapi import FastAPI, HTTPException
import mysql.connector
import os

app = FastAPI()

DB_HOST = os.getenv("DB_HOST", "localhost")
DB_USER = os.getenv("DB_USER", "app_user")
DB_NAME = os.getenv("DB_NAME", "app_db")

DB_PASSWORD_FILE = os.getenv("DB_PASSWORD_FILE", "/run/secrets/db_password")

def get_db_password():
    try:
        with open(DB_PASSWORD_FILE, "r") as f:
            return f.read().strip()
    except FileNotFoundError:
        return "" 

@app.get("/")
def read_root():
    return {"message": "Hello from FastAPI on Yandex Cloud!"}

@app.get("/health")
def health_check():
    password = get_db_password()
    try:
        connection = mysql.connector.connect(
            host=DB_HOST,
            user=DB_USER,
            password=password,
            database=DB_NAME
        )
        connection.close()
        return {"status": "healthy", "database": "connected"}
    except Exception as e:
        raise HTTPException(status_code=500, detail=f"Database connection failed: {str(e)}")
