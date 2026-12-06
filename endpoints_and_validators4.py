from typing import Annotated, Literal
from fastapi import FastAPI, Cookie, HTTPException, Query, Path, Form, UploadFile
from pydantic import AfterValidator, BaseModel, Field, field_validator, model_validator, EmailStr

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
content_type = {"image/jpeg", "image/png", "image/webp"}
size = 2048

@app.post("/users/avatar")
async def check_type_user(file: UploadFile):
    if file.content_type not in ("image/jpeg", "image/png", "image/webp"):
        raise HTTPException(status_code=422, detail="Неверный формат файла")

    file_bytes = await file.read()

    if len(file_bytes) > size:
        raise HTTPException(status_code=422, detail="Неверный размер файла")
    return file.content_type

#Задача 5
class EmployeeIn(BaseModel):
    full_name: str
    email: EmailStr
    password: str = Field(min_length=8)
    salary: int = Field(gt=0)
    departament: str

class EmployeeOut(BaseModel):
    id: int
    full_name: str
    email: EmailStr
    departament: str

employees_db = []
@app.post("/employees", response_model=EmployeeOut)
def empl0yee_post(employee: EmployeeIn):
    employe_dict = {"id": len(employees_db) + 1, ** employee.model_dump()}
    employees_db.append(employe_dict)
    return employe_dict