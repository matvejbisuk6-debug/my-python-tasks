from http.client import HTTPException
from typing import Annotated
from fastapi import FastAPI, Query, Depends, Header, HTTPException
from pydantic import BaseModel, Field, field_validator, model_validator

app = FastAPI()
#Задача 1
class User_create(BaseModel):
    username: str = Field(min_length=3, max_length=20),
    age: int = Field(ge=13, le=120),
    bio: str | None = Field(max_length=150)

    @field_validator("username")
    @classmethod
    def check(cls, value: str) -> str:
        if value == "admin":
            raise ValueError("Неправильное имя пользователя")
        return value.strip()

@app.post("/users/")
def create_user(user: User_create):
    return user

#Задача 2
@app.get("/products/")
def get_products(
        category: Annotated[str, Query(min_length=2)] = None,
        min_price: Annotated[float | None, Query(ge=0)] = None,
        max_price: Annotated[float | None, Query(ge=1)] = None,
        limit: Annotated[int, Query(ge=1, le=150)] = 10
):

    @model_validator(mode="after")
    def check_products(self):
        if self.min_price > self.max_price:
            raise ValueError("Минимальная цена не может быть больше максимальной")
        return {
            "category": category,
            "min_price": min_price,
            "max_price": max_price,
            "limit": limit
        }

#Задача 3
class FilterParams:
    def __init__(self,
                 page: int = Query(1, ge=1),
                 size: int = Query(10, ge=1, le=100),
                 ):
        self.page = page
        self.size = size

    def filter(self) -> dict[str ,int]:
        offset = (self.page - 1) * self.size
        return {
            "limit": self.size,
            "offset": offset
            }

@app.get("/articles/")
def get_comments(filter_params: Annotated[FilterParams, Depends()]):
    return filter_params

#Задача 4
def verify_api_key(
        X_API_Key: Annotated[str | None, Header()] = None
):
            if X_API_Key != "secret-token-123":
                raise HTTPException(status_code=403, detail="Доступ запрещен")
            return X_API_Key

@app.get("/secret_data/", dependencies=[Depends(verify_api_key)])
def get_api_key():
    return {"message": "Секретные данные получены"}

#Задача 5
