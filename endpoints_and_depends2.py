from fastapi import FastAPI, Header, HTTPException, Depends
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
    ip: request.client.host
    method: request.method
