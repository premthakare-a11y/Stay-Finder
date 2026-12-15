
from app.models import Hotel


hotel_list = [
    Hotel(
        id="1",
        name="The Grand Palace",
        location="Mumbai, Maharashtra",
        rating=4.8,
        pricePerNight=5500,
        description=(
            "Experience luxury and comfort at The Grand Palace. "
            "Enjoy elegant rooms, excellent dining, and premium hospitality."
        ),
        images=[
            "assets/images/hotel1.jpg",
        ],
        amenities=[
            "Free Wi-Fi",
            "Swimming Pool",
            "Restaurant",
            "Parking",
            "Air Conditioning",
            "Room Service",
        ],
    ),

    Hotel(
        id="2",
        name="Mountain View Resort",
        location="Lonavala, Maharashtra",
        rating=4.6,
        pricePerNight=4200,
        description=(
            "Relax in a beautiful mountain retreat surrounded by "
            "nature, scenic views, and peaceful surroundings."
        ),
        images=[
            "assets/images/hotel3.jpg",
            ],
        amenities=[
            "Free Wi-Fi",
            "Swimming Pool",
            "Spa",
            "Restaurant",
            "Parking",
        ],
    ),

    Hotel(
        id="3",
        name="Ocean Breeze Hotel",
        location="Goa, India",
        rating=4.5,
        pricePerNight=3800,
        description=(
            "Enjoy a relaxing coastal stay with comfortable rooms, "
            "friendly service, and easy access to the beach."
        ),
        images=[
                       "assets/images/hotel2.jpg",
        ],
        amenities=[
            "Free Wi-Fi",
            "Beach Access",
            "Restaurant",
            "Bar",
            "Room Service",
        ],
    ),
]
