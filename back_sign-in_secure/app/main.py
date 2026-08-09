from fastapi import FastAPI
from app.routes import document

app = FastAPI()

# Inclusion des routes
app.include_router(document.router, tags=["Documents"])

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0database", port=8000)