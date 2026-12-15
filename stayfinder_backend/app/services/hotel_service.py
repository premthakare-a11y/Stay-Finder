
from app.hotels_data import hotel_list


def get_all_hotels(
    search: str | None = None,
    filter_type: str | None = None,
    sort_by: str | None = None
):
    # Start with all hotels
    hotels = hotel_list.copy()

    # Search by hotel name or location
    if search:
        search_text = search.lower()

        hotels = [
            hotel for hotel in hotels
            if search_text in hotel.name.lower()
            or search_text in hotel.location.lower()
        ]

    # Apply filters
    if filter_type == "top_rated":
        hotels = [
            hotel for hotel in hotels
            if hotel.rating >= 4.7
        ]

    elif filter_type == "budget":
        hotels = [
            hotel for hotel in hotels
            if hotel.pricePerNight <= 4000
        ]

    # Apply sorting
    if sort_by == "price_asc":
        hotels.sort(key=lambda hotel: hotel.pricePerNight)

    elif sort_by == "price_desc":
        hotels.sort(
            key=lambda hotel: hotel.pricePerNight,
            reverse=True
        )

    return hotels


def get_hotel_by_id(hotel_id: str):
    for hotel in hotel_list:
        if hotel.id == hotel_id:
            return hotel

    return None
