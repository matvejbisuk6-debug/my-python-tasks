from datetime import datetime, date
from email.header import Header
from symtable import Class
from typing import Annotated, Literal
from fastapi import FastAPI, Depends, HTTPException, Path
from pydantic import BaseModel, field_validator, Field, model_validator

app = FastAPI()
#Задача 1
class BookingCreate(BaseModel):
    room_rate: str = Field(min_length=3)
    start_time: datetime
    duration_minutes: int = Field(ge=15, le=240)
    perticipants: list[str] = Field(min_length=1)

    @field_validator("duration_minutes")
    @classmethod
    def check(cls, value: int) -> int:
        if value % 15 != 0:
            raise ValueError("Ошибка время не кратно 15 минутам")
        return value


@app.post("/bookings/")
def check_working_hours(booking: Annotated[BookingCreate, Depends]):
    if (9 <= booking.starrtime.hour < 18):
        raise HTTPException(status_code=400, detail="Бронирование возможно только в рабочие часы(9:00-18:00)")
    return {"status": "confirmed", "booking": booking}

#Задача 2
class Rate_Limiter:
    def __init__(self, max_requests: int):
        self.max_requests = max_requests
        self.calls = 0

    def __call__(self):
        self.calls += 1
        if self.calls > self.max_requests:
            raise HTTPException(status_code=429, detail="Слишком большое значение")
        return self.calls

rate_limiter = Rate_Limiter(max_requests=3)

@app.get("/logs/")
def get_logs(
        request_number: Annotated[int, Depends(rate_limiter)],
        level: Literal["INFO", "WARNING", "ERROR"],
        date_from: date | None = None,
        date_to: date | None = None
):
    if date_from is not None and date_to is not None and date_to < date_from:
        raise HTTPException(status_code=422, detail="Некорректная дата")
    return {"request_number": request_number,
            "level": level,
            "date_from": date_from,
            "date_to": date_to
            }

#Задача 3
class ReviewCreate(BaseModel):
    rating: int = Field(ge=1, le=5),
    text: str = Field(min_length=10, max_length=500),

    @model_validator(mode="after")
    def review(self):
        if self.rating <= 2 and self.text < 30:
            raise ValueError("Некооректно")
        return self.text

    def get_user_from_header(X_User_Id: int = Header()):
        if g

@app.post("/items/{item_id}/reviews/")
def review_create(item_id: Annotated[int, Path(ge=1)]):
    pass