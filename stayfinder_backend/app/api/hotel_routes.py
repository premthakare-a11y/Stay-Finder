
from fastapi import APIRouter, HTTPException, Query

from app.models import Hotel
from app.services.hotel_service import (
    get_all_hotels,
    get_hotel_by_id
)


router = APIRouter(
    prefix="/hotels",
    tags=["Hotels"]
)


# Get hotels with search, filtering and sorting
@router.get("/", response_model=list[Hotel])
def get_hotels(
    search: str | None = Query(default=None, min_length=1),
    filter_type: str | None = Query(
        default=None,
        alias="filter"
    ),
    sort_by: str | None = Query(default=None)
):

    # Validate filter
    allowed_filters = ["top_rated", "budget"]

    if filter_type is not None and filter_type not in allowed_filters:
        raise HTTPException(
            status_code=400,
            detail="Invalid filter. Use top_rated or budget."
        )

    # Validate sorting
    allowed_sort_options = ["price_asc", "price_desc"]

    if sort_by is not None and sort_by not in allowed_sort_options:
        raise HTTPException(
            status_code=400,
            detail="Invalid sorting option. Use price_asc or price_desc."
        )

    return get_all_hotels(
        search=search,
        filter_type=filter_type,
        sort_by=sort_by
    )


# Get hotel by ID
@router.get("/{hotel_id}", response_model=Hotel)
def get_hotel_by_id_endpoint(hotel_id: str):

    hotel = get_hotel_by_id(hotel_id)

    if hotel is None:
        raise HTTPException(
            status_code=404,
            detail="Hotel not found"
        )

    return hotel
