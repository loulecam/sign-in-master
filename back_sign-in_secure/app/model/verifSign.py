import hashlib
from PyPDF2 import PdfReader
from cryptography.hazmat.primitives.asymmetric import padding
from cryptography.hazmat.primitives import serialization, hashes
from cryptography.hazmat.backends import default_backend
from cryptography.x509 import load_pem_x509_certificate
from cryptography.hazmat.primitives.asymmetric.padding import PKCS1v15
from cryptography import x509
from cryptography.hazmat.primitives.hashes import SHA256
import os

def load_public_key_from_certificate(certificate_file):
    """
    Extracts the RSA public key from a certificate file.

    Parameters:
        certificate_file (str): Path to the certificate file.

    Returns:
        object: The loaded public key.
    """
    with open(certificate_file, "rb") as cert_file:
        cert_data = cert_file.read()
        certificate = load_pem_x509_certificate(cert_data, backend=default_backend())
        public_key = certificate.public_key()
    return public_key

def decrypt_with_public_key(public_key, encrypted_data, original_data):
    """
    Verifies data using a public RSA key.

    Parameters:
        public_key_pem (bytes): The public key in PEM format.
        encrypted_data (bytes): The encrypted data to verify.
        original_data (bytes): The original data to compare against.

    Returns:
        bool: True if the verification succeeds, False otherwise.
    """

    try:
        public_key.verify(
            encrypted_data,
            original_data,
            padding.PKCS1v15(),
            hashes.SHA256()
        )
        return True
    except Exception as e:
        print(f"Verification failed: {e}")
        return False


if __name__ == "__main__":
    encrypted_hash = ""
    doc_hashed = ""
    path_to_certificate = ""
    public_key = load_public_key_from_certificate(path_to_certificate)
    # Decrypt the hash using the public key
    verification_result = decrypt_with_public_key(public_key, encrypted_hash, doc_hashed.encode('utf-8'))
    print(f"Verification result: {verification_result}")