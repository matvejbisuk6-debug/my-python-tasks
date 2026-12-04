from typing import Annotated
from fastapi import FastAPI, Cookie, HTTPException, Query, Path
from pydantic import AfterValidator, BaseModel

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
@app.post("/payment")
