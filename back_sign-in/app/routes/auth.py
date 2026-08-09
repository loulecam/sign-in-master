from fastapi import APIRouter, HTTPException, Depends, Form
from pydantic import BaseModel

from ..db.database import users_db, authenticated_users
from ..models.user import User
from ..auth.token import get_current_user, get_password_hash, verify_password, create_access_token

router = APIRouter()

# --- Modèles Pydantic ---
class Token(BaseModel):
    access_token: str
    token_type: str

class RegisterRequest(BaseModel):
    username: str
    password: str
    role: str

class LoginRequest(BaseModel):
    username: str
    password: str

class BiometricAuthRequest(BaseModel):
    user_id: str
    certificate: str

# --- Routes d'authentification ---

@router.post("/register", dependencies=[Depends(get_current_user)])
async def register(request: RegisterRequest):
    if request.username in users_db:
        raise HTTPException(status_code=400, detail="Nom d'utilisateur déjà pris")
    user_id = str(len(users_db) + 1)
    hashed_password = get_password_hash(request.password)
    users_db[request.username] = User(user_id, request.username, hashed_password, request.role)
    return {"message": "Utilisateur enregistré", "user_id": user_id}

@router.post("/login", response_model=Token)
async def login_for_access_token(request: LoginRequest):
    user_dict = users_db.get(request.username)
    if not user_dict or not verify_password(request.password, user_dict["password"]):
        raise HTTPException(status_code=400, detail="Identifiants invalides")
    user_id = user_dict.get("user_id")
    access_token = create_access_token(data={"sub": request.username, "user_id": user_id})
    return {"access_token": access_token, "token_type": "bearer"}

@router.post("/biometric", dependencies=[Depends(get_current_user)])
async def biometric_auth(request: BiometricAuthRequest):
    if request.certificate == "valid_certificate":
        authenticated_users.add(request.user_id)
        return {"message": "Utilisateur authentifié"}
    else:
        raise HTTPException(status_code=401, detail="Certificat invalide")

# --- Route sécurisée Hello World ---
@router.get("/hello", dependencies=[Depends(get_current_user)])
async def hello_world():
    return {"message": "Hello, World!"}