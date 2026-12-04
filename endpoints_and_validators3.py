from typing import Annotated
from datetime import datetime
from typing import Self
from fastapi import FastAPI, Query, Path
from pydantic import BaseModel, Field, EmailStr, field_validator, model_validator

app = FastAPI()
#Задача 1
@app.get("/items/{item_id}")
def validation_par(
        item_id: Annotated[int, Path(gt=1, description="целое число")],
        q: Annotated[str | None, Query(min_length=3, max_length=50, pattern="sehjfgjZnm")] = 10,
        limit: Annotated[int, Query(ge=1, le=100)] = 10
):
    return {"item_id": item_id,
            "q": q,
            "limit": limit
            }

#Задача 2
class UserCreate(BaseModel):
    username: str = Field(min_length=4, max_length=20)
    email: EmailStr
    age: int = Field(ge=18, le=120)
    tags: set[str]

@app.post("/users/register")
def validation_user(user: UserCreate):
    return user

#Задача 3
class PromoCodeCreate(BaseModel):
    code: str

    @field_validator("code")
    @classmethod
    def check_promocode(cls, value: str) -> str:
        if len(value) != 8:
            raise ValueError("Промокод должен состоять из 8 символов")

        bad_words = ["admin", "test"]
        for i in bad_words:
            if i in value.lower():
                raise ValueError(f"Промокод не должен содержать слово {i}")

        return value

@app.post("/promocode/")
def validation_promo(promo: PromoCodeCreate):
    return promo

#Задача 4
class BookingCreate(BaseModel):
    start_time: datetime
    end_time: datetime
    participants_count: int = Field(ge=1)
    is_vip: bool = False

    @model_validator(mode="after")
    def check_dates(self) -> Self:
        if self.end_time <= self.start_time:
             raise ValueError("Время окончания должно быть позже времени начала")
        return self


@app.post("/bookings")
def create_booking(booking: BookingCreate):
    return booking

#Задача 5
class OrderItem(BaseModel):
    product_id: int
    quantity: int
    price: int

class OrderCreate(BaseModel):
    items: list[OrderItem]

    @field_validator("items")
    @classmethod
    def sum(cls, value: list[OrderItem]) -> list[OrderItem]:
        total = sum(item.quantity * item.price for item in value)
        if total >= 100000:
            raise ValueError("Сумма слишком велика")
        return value

@app.post("/orders")
def return_sum(craete: OrderCreate):
    return craete