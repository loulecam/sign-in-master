from datetime import datetime

from fastapi.responses import FileResponse
from fastapi import APIRouter, UploadFile, File, HTTPException, Depends, Query
from typing import List, Optional

from pydantic import BaseModel
import os
import shutil

from ..db.database import documents_db, authenticated_users
from ..models.document import Document
from ..auth.token import get_current_user
from fastapi import Form
from ..models.generateSignature import generate_text_image
from ..models.modifypdf import add_signature_to_pdf

router = APIRouter()

class UploadDocumentRequest(BaseModel):
    assigned_to: List[str]

UPLOAD_DIR = os.path.join(os.path.dirname(__file__), '..', 'processed_files')

def save_file_with_id(file_content: bytes, filename: str, doc_id: str) -> str:
    base_name, ext = os.path.splitext(filename)
    unique_filename = f"{base_name}_{doc_id}{ext}"
    file_path = os.path.join(UPLOAD_DIR, unique_filename)
    with open(file_path, "wb") as f:
        f.write(file_content)
    return file_path

def get_authenticated_user(user_id: str):
    #if user_id not in authenticated_users:
        #raise HTTPException(status_code=401, detail="Authentification requise")
    return user_id

@router.post("/upload", dependencies=[Depends(get_current_user)])
async def upload_document(assigned_to: str = Form(...),
                          file: UploadFile = File(...),
                          user=Depends(get_current_user)):
    if file.content_type not in ["application/pdf", "application/msword"]:
        raise HTTPException(status_code=400, detail="Format de fichier invalide")

    file_content = await file.read()
    doc_id = str(len(documents_db) + 1)
    file_path = save_file_with_id(file_content, file.filename, doc_id)

    documents_db[doc_id] = Document(
        doc_id=doc_id,
        filename=os.path.basename(file_path),
        assigned_to=assigned_to,
        uploaded_by=user["user_id"]
    ).__dict__

    return {
        "message": "Document téléversé avec succès",
        "doc_id": doc_id,
        "file_path": file_path
    }


class DocumentAssigned(BaseModel):
    user_id: str
    is_signed: Optional[bool] = Query(None)


@router.get("/assigned-document", dependencies=[Depends(get_current_user)])
async def get_assigned_documents(user=Depends(get_current_user), is_signed: Optional[bool] = Query(None)):
    """
    Récupère les documents assignés à un utilisateur spécifique.
    :param user_id: ID de l'utilisateur (passé comme paramètre de requête).
    :param is_signed: Filtre optionnel sur l'état de signature.
    :return: Liste des documents assignés.
    """
    if not documents_db:
        raise HTTPException(status_code=404, detail="Aucun document disponible")

    assigned_docs = [
        doc for doc in documents_db.values() if user["user_id"] == doc["assigned_to"]
    ]

    if is_signed is not None:
        if is_signed:
            assigned_docs = [
                doc for doc in assigned_docs if doc["is_signed"]
            ]
        else:
            assigned_docs = [
                doc for doc in assigned_docs if not doc["is_signed"]
            ]

    if not assigned_docs:
        raise HTTPException(status_code=404, detail="Aucun document assigné à cet utilisateur")

    return {"documents": assigned_docs}



@router.get("/get-document-in-gestion")
async def get_documents_in_gestion(user=Depends(get_current_user)):
    if not documents_db:
        raise HTTPException(status_code=404, detail="Aucun document disponible")

    user_uploaded_docs = [
        doc for doc in documents_db.values() if doc["uploaded_by"] == user["user_id"]
    ]

    if not user_uploaded_docs:
        raise HTTPException(status_code=404, detail="Aucun document uploadé par cet utilisateur")

    classified_docs = {}
    for doc in user_uploaded_docs:
        for assigned_user in doc["assigned_to"]:
            if assigned_user not in classified_docs:
                classified_docs[assigned_user] = {"signed": [], "not_signed": []}
            if doc["is_signed"]:
                classified_docs[assigned_user]["signed"].append(doc)
            else:
                classified_docs[assigned_user]["not_signed"].append(doc)

    return {"documents": classified_docs}




# Vérifie si l'utilisateur a accès au document
def has_access_to_document(user_id: str, filename: str):
    for doc in documents_db.values():
        if doc["filename"] == filename and (user_id == doc["uploaded_by"] or user_id in doc["assigned_to"]):
            return True
    return False



# Route pour signer un document
@router.post("/sign", dependencies=[Depends(get_current_user)])
async def sign_document(filename: str = Form(None),
                        sign: Optional[str]= Form(None),
                        file: Optional[UploadFile]= File(None), 
                        user=Depends(get_current_user)):

    if not has_access_to_document(user['user_id'], filename):
        raise HTTPException(status_code=403, detail="Accès refusé au document.")

    filename_local = f"{filename}"
    source_path = f"./app/processed_files/{filename_local}"
    user_folder = f"./app/to_sign_documents/{user['user_id']}"
    destination_path = f"{user_folder}/{filename_local}"

    # Crée le dossier utilisateur s'il n'existe pas
    os.makedirs(user_folder, exist_ok=True)

    # Vérifie si le fichier existe
    if not os.path.isfile(source_path):
        raise HTTPException(status_code=404, detail=f"Fichier introuvable {source_path}")

    if file:
        # Traiter la signature sous forme d'image
        file_content = await file.read()
        with open("./app/models/sigpng/signature.png", "wb") as f:
            f.write(file_content)
        add_signature_to_pdf(source_path, destination_path, "./app/models/sigpng/signature.png")
        return {"message": "Image reçue", "filename": file.filename, "size": len(file_content)}
    
    elif sign:
        # Traiter la signature sous forme de texte
        generate_text_image("./app/models/sigpng/signature.png",sign,"./app/models/fonts/SigFont.otf",font_size=140)
        add_signature_to_pdf(source_path, destination_path, "./app/models/sigpng/signature.png")
        return {"message": "Signature textuelle reçue", "sign": sign}
    else:
        raise HTTPException(status_code=400, detail="Aucune signature fournie.")


    # Copie le fichier dans le dossier utilisateur
    # shutil.copy2(source_path, destination_path)

    return {
        "message": f"Document prés à signé et copié dans {destination_path}",
        "source_path": source_path,
        "destination_path": destination_path,
        "user": user
    }

# Route pour récupérer un PDF par son nom
@router.get("/get-pdf/{filename}", dependencies=[Depends(get_current_user)])
async def get_pdf(filename: str, user=Depends(get_current_user)):
    if not has_access_to_document(user['user_id'], filename):
        raise HTTPException(status_code=403, detail="Accès refusé au document.")
    file_path = f"./app/processed_files/{filename}"
    if not os.path.isfile(file_path):
        raise HTTPException(status_code=404, detail=f"Fichier introuvable : {file_path}")
    return FileResponse(path=file_path, filename=f"{filename}", media_type="application/pdf")


# Met à jour le document comme signé
def update_document_signed_status(filename: str):
    for doc in documents_db.values():
        if doc["filename"] == filename:
            doc["is_signed"] = True
            doc["signed_at"] = datetime.now()
            break

@router.get("/check-document/{filename}", dependencies=[Depends(get_current_user)])
async def check_document(filename: str, user=Depends(get_current_user)):
    filename_no_ext = filename.replace(".pdf", "")
    file_path_pdf = f"./app/to_sign_documents/{user['user_id']}/{filename_no_ext}_signed.pdf"
    file_path_sig = f"./app/to_sign_documents/{user['user_id']}/{filename_no_ext}_signed.sig"

    if os.path.isfile(file_path_pdf):
        update_document_signed_status(filename)
        processed_dir = f"./app/processed_files"
        os.makedirs(processed_dir, exist_ok=True)

        # Déplacement du PDF signé sans le suffixe _signed
        dest_pdf = os.path.join(processed_dir, f"{filename_no_ext}.pdf")
        shutil.move(file_path_pdf, dest_pdf)

        # Déplacement du fichier .sig sans le suffixe _signed
        if os.path.isfile(file_path_sig):
            dest_sig = os.path.join(processed_dir, f"{filename_no_ext}.sig")
            shutil.move(file_path_sig, dest_sig)

        return FileResponse(path=dest_pdf, filename=f"{filename}", media_type="application/pdf")
    else:
        raise HTTPException(status_code=404, detail=f"Document non trouvé : {file_path_pdf}")




@router.delete("/{doc_id}", dependencies=[Depends(get_current_user)])
async def delete_document(doc_id: str, user=Depends(get_current_user)):
    document = documents_db.get(doc_id)
    print(document)
    if not has_access_to_document(user['user_id'], document["filename"]):
        raise HTTPException(status_code=403, detail="Accès refusé au document.")
    if not document:
        raise HTTPException(status_code=404, detail="Document non trouvé")

    if document["uploaded_by"] != user['user_id']:
        raise HTTPException(status_code=403, detail="Action non autorisée")

    file_path = os.path.join(UPLOAD_DIR, document["filename"])
    if os.path.exists(file_path):
        os.remove(file_path)

    del documents_db[doc_id]

    return {"message": "Document supprimé avec succès", "doc_id": doc_id}

@router.put("/documents/{doc_id}/signataires", dependencies=[Depends(get_current_user)])
async def update_signataires(doc_id: str, signataire: str, user=Depends(get_current_user)):
    document = documents_db.get(doc_id)
    if not document:
        raise HTTPException(status_code=404, detail="Document non trouvé")
    if not has_access_to_document(user['user_id'], document["filename"]):
        raise HTTPException(status_code=403, detail="Accès refusé au document.")

    document.signataire = signataire
    return {
        "message": "signataire mise à jour avec succès",
        "doc_id": doc_id,
        "signataires": document.signataires
    }

@router.get("/documents/{doc_id}/signataires", dependencies=[Depends(get_current_user)])
async def get_signataires(doc_id: str, user=Depends(get_current_user)):
    document = documents_db.get(doc_id)
    if not document:
        raise HTTPException(status_code=404, detail="Document non trouvé")
    if not has_access_to_document(user['user_id'], document["filename"]):
        raise HTTPException(status_code=403, detail="Accès refusé au document.")
    return {
        "doc_id": doc_id,
        "signataires": document.signataires
    }
