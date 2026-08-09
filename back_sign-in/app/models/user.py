from typing import List, Optional

class User:
    def __init__(
        self,
        user_id: str,
        username: str,
        password: str,
        role: str,
        email: Optional[str] = None,
        phone_number: Optional[str] = None,
        assigned_documents: Optional[List[str]] = None,
    ):
        self.user_id = user_id
        self.username = username
        self.password = password
        self.role = role
        self.email = email
        self.phone_number = phone_number
        self.assigned_documents = assigned_documents if assigned_documents else []
