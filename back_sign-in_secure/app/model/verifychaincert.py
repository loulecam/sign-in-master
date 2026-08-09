from cryptography import x509
from cryptography.hazmat.primitives.asymmetric import rsa
from cryptography.hazmat.primitives.asymmetric.padding import PKCS1v15
from cryptography.hazmat.primitives.hashes import SHA256
from cryptography.hazmat.backends import default_backend
import os

def load_certificates_from_chain(chain_file_path):
    with open(chain_file_path, 'rb') as f:
        chain_data = f.read()

    # Split the chain file into individual certificates
    certificates = []
    for cert_data in chain_data.split(b"-----END CERTIFICATE-----"):
        cert_data = cert_data.strip()
        if cert_data:
            cert_data += b"-----END CERTIFICATE-----"
            cert = x509.load_pem_x509_certificate(cert_data, backend=default_backend())
            certificates.append(cert)

    return certificates

def verify_chain(certs):
    for i in range(len(certs) - 1):
        issuer = certs[i + 1]
        subject = certs[i]

        try:
            # Verify that the current certificate is signed by its parent
            issuer.public_key().verify(
                signature=subject.signature,
                data=subject.tbs_certificate_bytes,
                padding=PKCS1v15(),
                algorithm=SHA256()
            )
        except Exception as e:
            return False, f"Verification failed: {e}"

    # Optionally, check if the root certificate is self-signed
    root = certs[-1]
    try:
        root.public_key().verify(
            signature=root.signature,
            data=root.tbs_certificate_bytes,
            padding=PKCS1v15(),
            algorithm=SHA256()
        )
    except Exception as e:
        return False, f"Root verification failed: {e}"

    return True, "Certificate chain is valid"

if __name__ == "__main__":
    chain_file = "certificates/chain.pem"
    if not os.path.exists(chain_file):
        print(f"File {chain_file} not found.")
        exit(1)

    certificates = load_certificates_from_chain(chain_file)
    is_valid, message = verify_chain(certificates)
    print(message)