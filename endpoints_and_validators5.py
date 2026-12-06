from fastapi import FastAPI, Query, HTTPException
from pydantic import BaseModel, ConfigDict, Field, model_validator, HttpUrl, SecretStr, field_validator, IPvAnyAddress
from typing_extensions import Literal, Annotated

app = FastAPI()

#Задача 1
class AccountSettings(BaseModel):
    model_config = ConfigDict(extra="forbid", str_strip_whitespace=True)
    theme: Literal["light", "dark"]
    notifications_enabled: bool
    language: str = Field(pattern=r"^[a-z]{2}$")

@app.put("/settings")
def check_account(account: AccountSettings):
    return account

#Задача 2
class CatalogFilter(BaseModel):
    page: int = Field(default=1, ge=1)
    size: int = Field(default=20, ge=1)
    min_price: float | None = Field(default=None, ge=0)
    max_price: float | None = Field(default=None, ge=0)
    sort_by: Literal["price", "rating", "newest"] = "newest"

    @model_validator(mode="after")
    def check_catalog(self):
        if self.min_price is not None and self.max_price is not None:
            if self.min_price > self.max_price:
                raise ValueError("Минимальная цена не может быть больше максимальной")
        return self

@app.get("/catalog")
def get_catalog(catalog: Annotated[CatalogFilter, Query()]):
    return catalog

#Задача 3
class ArticleUpdate(BaseModel):
    title: str | None = Field(default=None, min_length=5, max_length=120)
    content: str | None = Field(default=None, min_length=20)
    is_published: bool | None = None

    @model_validator(mode="after")
    def check_article(self):
        if self.title is None and self.content is None and self.is_published is None:
            raise ValueError("Необходимо передать хотябы одно поле для обновления")
        return self

@app.patch("/articles/{article_id}")
def patch_article(article_id: int, article: ArticleUpdate):
    arcticle1 = article.model_dump(exclude_unset=True)
    article.append(arcticle1)
    return {
        "article_id": article_id,
        **arcticle1
    }

#Задача 4
class WebhookCreate(BaseModel):
    target_url: HttpUrl
    allowed_ip: IPvAnyAddress
    signing_secret: SecretStr = Field(min_length=16)

    @field_validator("target_url")
    @classmethod
    def check_https(cls, v: HttpUrl) -> HttpUrl:
        if v.scheme != "https":
            raise ValueError("URL вебхука должен использовать протокол https")
        return v

@app.post("/webhooks")
def post_webhook(webhook: WebhookCreate):
    print(webhook)
    print(webhook.signing_secret.get_secret_value())
    return webhook

#Задача 5
Taken_domains = {"google.com", "yandex.ru", "tiangolo.com"}

class DomainCreate(BaseModel):
    domain: str = Field(pattern="^[a-z0-9]+(\.[a-z]{2,})+$")

@app.post("/domains")
async def register_domain(domain: DomainCreate):
    if domain.domain in Taken_domains:
        raise HTTPException(status_code=409, detail="Этот домен уже занят")
    return {"domain": domain.domain, "status": "registered"}
