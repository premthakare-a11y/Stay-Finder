
from pydantic import BaseModel


class Hotel(BaseModel):
    id: str
    name: str
    location: str
    rating: float
    pricePerNight: int
    description: str
    images: list[str]
    amenities: list[str]
    isFavorite: bool = False
