from typing import Annotated, Literal
from fastapi import FastAPI, Cookie, HTTPException, Query, Path, Form
from pydantic import AfterValidator, BaseModel, Field, field_validator, model_validator,
from starlette.datastructures import UploadFile

app = FastAPI()

#Задача 1
@app.get("/secure-data")
def check_data(
        x_api_key: Annotated[str | None, Query(max_length=32)] = None,
        user_agent: Annotated[str,Query()] = ...,
        session_id: Annotated[str| None, Cookie(pattern="^sess_")] = None,
):
    if "bot" in user_agent.lower():
        raise HTTPException(status_code=403, detail="Access denied for bots")

    return {
        "x_api_key": x_api_key,
        "user_agent": user_agent,
        "ses=ssion_id": session_id,
    }

#Задача 2
def cleaned_string(value: str) -> str:
    cleaned = value.strip()
    if len(value) < 1:
        raise ValueError("Строка не должна быть пустой или состоять только из пробелов")
    return cleaned

CleanStr = Annotated[str, AfterValidator(cleaned_string)]

def check_num(value: float) -> float:
    value = round(value)
    if value <= 0:
        raise ValueError("Недопустимое значение")
    return value

PositivePost = Annotated[float, AfterValidator(check_num)]

class CleanedCheck(BaseModel):
    clean: CleanStr
    positive: PositivePost

@app.post("/products")
def create(clean: CleanedCheck):
    return clean

#Задача 3
class CardCrypto(BaseModel):
    type: Literal["card", "crypto"]
    card_number: str = Field(max_length=16)
    cvv: str = Field(max_length=3)
    wallet_adress: str = Field(min_length=26, max_length=42)
    network: Literal["TRC20", "ERC20", "TON"]

    @model_validator(mode="after")
    def check(self):
        if self.type == "card":
            if not self.card_number or not self.cvv:
                raise ValueError("Для оплаты картой обязательны card_number и cvv")
        elif self.type == "crypto":
            if not self.wallet_adress or not self.network:
                raise ValueError("Для оплатой обязательны wallet_adress и network")

@app.post("/payment")
def payment_method(type: CardCrypto):
    return type

#Задача 4
class User(BaseModel):
    file: UploadFile
    alt_text: str| None = Form(default=None, max_length=100)
    content_type: Literal["image/jpeg", "image/png", "image/webp"]
    size: int

    @model_validator(mode="after")
    def check1(self):
        if "image/jpeg" and "image/png" and "image/webp" not in self.content_type:
            raise HTTPException(status_code=422, detail=...)
        elif await file.read(self.size) and len(self.size) > 2048:
            raise HTTPException(status_code=422, detail=...)

@app.post("/users/avatar")
def check_type_user(user: User):
    return user

