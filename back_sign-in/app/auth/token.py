from fastapi import APIRouter, HTTPException, Depends
from fastapi.security import OAuth2PasswordBearer, OAuth2PasswordRequestForm
from datetime import datetime, timedelta
import jwt
from passlib.context import CryptContext
from pydantic import BaseModel

from ..db.database import users_db

router = APIRouter()

class UserModel(BaseModel):
    username: str
    role: str
    user_id: str

# --- Sécurité des mots de passe ---
pwd_context = CryptContext(schemes=["bcrypt"], deprecated="auto")

# --- Configuration ---
SECRET_KEY = "secret_key_super_securisee"
ALGORITHM = "HS256"
ACCESS_TOKEN_EXPIRE_MINUTES = 30

# --- Authentification avec OAuth2 ---
oauth2_scheme = OAuth2PasswordBearer(tokenUrl="auth/login")

# --- Fonctions utilitaires ---
def verify_password(plain_password, hashed_password):
    return pwd_context.verify(plain_password, hashed_password)

def get_password_hash(password):
    return pwd_context.hash(password)

def get_user(username: str):
    user = users_db.get(username)
    if user:
        return UserModel(username=user["username"], role=user["role"], user_id=user["user_id"])
    return None

def create_access_token(data: dict, expires_delta: timedelta = None):
    to_encode = data.copy()
    expire = datetime.utcnow() + (expires_delta or timedelta(minutes=ACCESS_TOKEN_EXPIRE_MINUTES))
    to_encode.update({"exp": expire})
    return jwt.encode(to_encode, SECRET_KEY, algorithm=ALGORITHM)

async def get_current_user(token: str = Depends(oauth2_scheme)):
    try:
        payload = jwt.decode(token, SECRET_KEY, algorithms=[ALGORITHM])
        username: str = payload.get("sub")
        user_id: str = payload.get("user_id")
        if username is None or user_id is None:
            raise HTTPException(status_code=401, detail="Token invalide")
        user = get_user(username)
        if user is None:
            raise HTTPException(status_code=401, detail="Utilisateur non trouvé")
        return {"username": user.username, "role": user.role, "user_id": user_id}
    except jwt.ExpiredSignatureError:
        raise HTTPException(status_code=401, detail="Token expiré")
    except jwt.InvalidTokenError:
        raise HTTPException(status_code=401, detail="Token invalide")