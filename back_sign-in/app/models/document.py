from typing import List, Optional
from datetime import datetime

class Document:
    def __init__(
        self,
        doc_id: str,
        filename: str,
        assigned_to: str,
        uploaded_by: str,
        uploaded_at: Optional[datetime] = None,
        is_signed: bool = False,
        signed_at: Optional[datetime] = None,
    ):
        self.doc_id = doc_id
        self.filename = filename
        self.assigned_to = assigned_to
        self.uploaded_by = uploaded_by
        self.uploaded_at = uploaded_at or datetime.now()
        self.is_signed = is_signed
        self.signed_at = signed_at
