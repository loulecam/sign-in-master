from datetime import datetime
from passlib.context import CryptContext

# --- Sécurité des mots de passe ---
pwd_context = CryptContext(schemes=["bcrypt"], deprecated="auto")


users_db = {
    "alice": {
        "user_id": "1",
        "username": "alice",
        "password": pwd_context.hash("password123"),
        "role": "signataire"
    }
}


documents_db = {
    "doc1": {
        "doc_id": "doc1",
        "filename": "caf.pdf",
        "assigned_to": "1",
        "uploaded_by": "1",
        "uploaded_at": datetime(2025, 1, 14, 10, 30),
        "is_signed": False,
        "signed_at": None,
    },
    "doc2": {
        "doc_id": "doc2",
        "filename": "certificat2.pdf",
        "assigned_to": "3",
        "uploaded_by": "2",
        "uploaded_at": datetime(2025, 1, 14, 11, 0),
        "is_signed": True,
        "signed_at": datetime(2025, 1, 14, 11, 15),
    },
}


authenticated_users = set()
