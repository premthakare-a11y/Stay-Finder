
from fastapi import FastAPI

from app.api.hotel_routes import router as hotel_router


# Create the FastAPI application
app = FastAPI(
    title="StayFinder Hotel Service",
    description="Independent microservice for hotel management",
    version="1.0.0"
)


# Register hotel API routes
app.include_router(hotel_router)


# Root endpoint
@app.get("/")
def home():
    return {
        "message": "Welcome to StayFinder Hotel Service!",
        "status": "Running"
    }


# Health-check endpoint
@app.get("/health")
def health_check():
    return {
        "status": "healthy",
        "service": "StayFinder Hotel Service"
    }
