from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from app.database import supabase

app = FastAPI()

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_methods=["*"],
    allow_headers=["*"],
)


@app.get("/")
def home():
    return {"message": "Backend is Running"}


@app.get("/events")
def get_events(
    city: str | None = None,
    category: str | None = None
):
    query = supabase.table("events").select("*")

    if city is not None:
        query = query.ilike("city", city)

    if category is not None:
        query = query.ilike("category", category)

    response = query.order("id").execute()

    return response.data


@app.get("/events/{event_id}")
def get_event(event_id: int):
    response = (
        supabase.table("events")
        .select("*")
        .eq("id", event_id)
        .execute()
    )

    if not response.data:
        raise HTTPException(
            status_code=404,
            detail="Event not found"
        )

    return response.data[0]
