import asyncio
import time
from http.client import HTTPException
from typing import Annotated
from fastapi.security import OAuth2PasswordBearer

from fastapi import FastAPI, Response, Depends, Form

app = FastAPI()
#Задача 1
async  def add_process_time(response: Response):
    start_time = time.perf_counter()
    try: time.perf_counter()
    finally: elapsed = (time.perf_counter() - start_time) * 1000
    response.headers["X-Process-Time-Ms"] = f"{elapsed:.2f}"

Process_timeDep = Annotated[dict, Depends(add_process_time)]

@app.get("/heavy-task")
async  def get_heavy_task(get_process: Process_timeDep):
    await asyncio.sleep(0.5)
    return {"status": "done"}

#Задача 2
oauth2_scheme = OAuth2PasswordBearer(tokenUrl="login")

def get_user_from_token(token: Annotated[str, Depends(oauth2_scheme)]):
    if not token.startswith("token_for_for_"):
        raise HTTPException(status_code=401, detail="...")
    return {"username": token}

UserDep = Annotated[dict, Depends(get_user_from_token)]

@app.get("/me")
def get_me(user: UserDep):
    return user

@app.post("/login")
def post_login(username: str = Form()):
    return {"access_token": f"token_for_{username}", "token_type": "bearer"}

#Задача 3
class FakeUserRepo:
    def get_by_id(self, user_id: int) -> dict | None:
        pass

class UserService:
    def __init__(self, repo: Annotated[FakeUserRepo, Depends()]):
        self.repo = repo

    def get_user_profile(self, user_id: int):
        pass

        user = self.repo.get_by_id(user_id)
        if user is None:
            raise HTTPException(status_code=404, detail="Пользователь не найден")
        return user

@app.get("/v2/users/{user_id")
def get_user(user_id: int, service: Annotated[UserService, Depends()]):
    return service.get_user_profile(user_id)

#Задача 4
def db_transaction():
    print("START TRANSACTION")
    try:
        yield {"status": "active"}
    except Exception:
        print("ROLLBACK TRANSACTION")
        raise
    else:
         print("COMMIT TRANSACTION(успех)")

TransactionDep = Annotated[dict, Depends(db_transaction)]

@app.post("/transfer")
def post_transfer(amount: int, transaction: TransactionDep):
    if amount <= 0:
        raise ValueError("Некорректная сумма")
    return transaction

#Задача 5
def get_payment_gateway():
    return {"mode": "REAL_BANK",
            "charge_fee": True
            }

@app.post("/checkout")
def get_payment_gateaway():
    return {"gateway": gateway["mode"], "paid": True}
