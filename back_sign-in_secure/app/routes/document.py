import base64
from fastapi import APIRouter, UploadFile, File, HTTPException, Depends
from typing import List
from glob import glob
import hashlib
from PyPDF2 import PdfReader
from cryptography.hazmat.backends import default_backend
from cryptography.x509 import load_pem_x509_certificate
from cryptography import x509
import os
import shutil

from pydantic import BaseModel
from typing import List, Optional
from fastapi import APIRouter, HTTPException, Query

from ..model.verifSign import load_public_key_from_certificate, decrypt_with_public_key
from ..model.verifychaincert import verify_chain, load_certificates_from_chain


def hash_pdf_content(pdf_path, hash_algorithm='sha256'):
    """
    Reads the content of a PDF file and computes a hash of the text.

    Parameters:
        pdf_path (str): Path to the PDF file.
        hash_algorithm (str): Hash algorithm to use (default: 'sha256').

    Returns:
        str: Hexadecimal hash of the PDF content.
    """
    try:
        # Initialize the hash object
        hash_func = hashlib.new(hash_algorithm)

        # Read the PDF content
        reader = PdfReader(pdf_path)
        
        for page in reader.pages:
            text = page.extract_text()  # Extract text from each page
            hash_func.update(text.encode('utf-8'))  # Update the hash with text content

        # Return the hex digest of the hash
        return hash_func.hexdigest()

    except FileNotFoundError:
        return f"Error: File '{pdf_path}' not found."
    except ValueError:
        return f"Error: Unsupported hash algorithm '{hash_algorithm}'."
    except Exception as e:
        return f"An error occurred: {e}"

def save_certificate(cert_name, cert_as_string):
    # Path to save the PEM file
    pem_file_path = f"./app/certificats/{cert_name}"

    # Write the certificate to a PEM file
    with open(pem_file_path, "w") as pem_file:
        pem_file.write(cert_as_string)


router = APIRouter()


@router.get("/getHash/{id}")
async def get_assigned_documents(id: str):
    file_list = glob(f"../back_sign-in/app/to_sign_documents/{id}/*.pdf")
    if len(file_list) == 0:
        return {"hash":[]}
    file_path = glob(f"../back_sign-in/app/to_sign_documents/{id}/*.pdf")[0]

    if not os.path.isfile(file_path):
        raise HTTPException(status_code=404, detail=f"Fichier introuvable {file_path}")
    
    hash_result = hash_pdf_content(file_path, "sha256")
    return {"hash":{hash_result}}

class Signature(BaseModel):
    signed_hash: str
    chain_cert: str
    sig_cert: str
    id: str

@router.post("/postHash")
async def receive_and_verify_signature(response: Signature):
    save_certificate("chain.pem", response.chain_cert)
    save_certificate("sigcert.pem", response.sig_cert)

    pdf_file_path = glob(f"../back_sign-in/app/to_sign_documents/{response.id}/*.pdf")[0]

    if not os.path.isfile(pdf_file_path):
        raise HTTPException(status_code=404, detail=f"Fichier introuvable {pdf_file_path}")
    
    hash_result = hash_pdf_content(pdf_file_path, "sha256")

    public_key = load_public_key_from_certificate("./app/certificats/sigcert.pem")
    verification_sig_result = decrypt_with_public_key(public_key, base64.b64decode(response.signed_hash), hash_result.encode('utf-8'))


    certificates = load_certificates_from_chain("./app/certificats/chain.pem")
    verification_chain_certificate, message = verify_chain(certificates)

    if verification_chain_certificate and verification_sig_result:
        # -- Write the signature in a separate file
        file_name = os.path.splitext(os.path.basename(pdf_file_path))[0]
        sig_file_path = f'../back_sign-in/app/to_sign_documents/{response.id}/{file_name}_signed.sig'

        with open(sig_file_path, 'w') as file:
            # Read the content of the file
            file.write(response.signed_hash)

        # -- Move the document to the signed_document directory
        #os.rename(pdf_file_path, f"../back_sign-in/app/signed_documents/signed_{file_name}.pdf")
        #os.replace(pdf_file_path, f"../back_sign-in/app/signed_documents/signed_{file_name}.pdf")
        shutil.move(pdf_file_path, f"../back_sign-in/app/to_sign_documents/{response.id}/{file_name}_signed.pdf")

    else:
        print("PROBLEMS") # DEBUG HERE












