import time

from fastapi import FastAPI, Header, HTTPException, Depends, Request
from starlette.background import BackgroundTasks
from starlette.requests import Request
from typing_extensions import Annotated

app = FastAPI()

#Задача 1
class RoleChecker:
    def __init__(self, allowed_roles: list[str]):
        self.allowed_roles = allowed_roles
    def __call__(self, x_role: str = Header()) -> str:
        if x_role not in self.allowed_roles:
            raise HTTPException(status_code=403, detail=f"Требуется одна из ролей: {self.allowed_roles}")
        return x_role

@app.get("/moderation")
def get_moderation(role: Annotated[str, Depends(RoleChecker(["moderator", "admin"]))]):
    return role

@app.post("/billing")
def post_billing(role: Annotated[str, Depends(RoleChecker(["admin"]))]):
    return role

#Задача 2
COUNTER = 0
def get_step_number():
    global COUNTER
    COUNTER += 1
    return COUNTER

def step_one(current_numbers: Annotated[int, Depends(get_step_number)]):
    return current_numbers

def step_two(current: Annotated[int, Depends(get_step_number, use_cache=False)]):
    return current

@app.get("/steps")
def get_steps(s1: Annotated[int, Depends(step_one)], s2: Annotated[int, Depends(step_two)]):
    return {
        "step_1": s1,
        "step_2": s2
    }

#Задача 3
def get_client_info(request: Request) -> dict:
    return {"ip": request.client.host,
            "method": request.method,
            "path": request.url.path,
            "user_agent": request.headers.get("user-agent", "not_provided")
            }

RequestDep = Annotated[dict, Depends(get_client_info)]

@app.post("/feedback")
def post_request(client_info: RequestDep, message: str):
    return {"status": "received",
            "message": message,
            "meta": client_info
            }

#Задача 4
def write_audit_log(x_user: str):
    time.sleep(2)
    print(f"[AUDIT] Пользователь {x_user} выполнил критическое действие")
    return x_user

async def audit_logger(background_tasks: BackgroundTasks):
    background_tasks.add_task(write_audit_log, "Matvey")

loggerDep = Annotated[str, Depends(audit_logger)]

@app.delete("/records/{record_id}")
async def records_delete(records_logger: loggerDep, record_id: int):
    return {"records_logger": records_logger,
            "record_id": record_id
            }

#Задача 5
MAINTENANCE_MODE = True

def check_maintenance(x_bypass_maintenance: str | None = Header(default=None)):
    if MAINTENANCE_MODE == True and x_bypass_maintenance != "let-me-in":
        raise HTTPException(status_code=503, detail="Сервер натехническом обслуживании")
    return x_bypass_maintenance

app_maint = FastAPI(dependencies=[Depends(check_maintenance)])

@app_maint.get("/ping")
def get_ping():
    return {"status": "pong"}

@app_maint.get("/info")
def get_info():
    return {"app": "FastAPI"}
