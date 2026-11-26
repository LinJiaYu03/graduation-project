from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session

from app.core.deps import require_permission
from app.core.rbac import Perm
from app.db.database import get_db
from app.schemas.tag import TagCreateRequest, TagUpdateRequest
from app.services import tag_services

tag_router = APIRouter()


@tag_router.get("/options")
def tag_options(db: Session = Depends(get_db)):
    return tag_services.get_tag_options(db)


@tag_router.get("")
def list_tags(
    db: Session = Depends(get_db),
    current_user=Depends(require_permission(Perm.TAG_MANAGE)),
):
    return tag_services.list_tags(db)


@tag_router.post("")
def create_tag(
    request: TagCreateRequest,
    db: Session = Depends(get_db),
    current_user=Depends(require_permission(Perm.TAG_MANAGE)),
):
    return tag_services.create_tag(db, request)


@tag_router.put("/{tag_id}")
def update_tag(
    tag_id: int,
    request: TagUpdateRequest,
    db: Session = Depends(get_db),
    current_user=Depends(require_permission(Perm.TAG_MANAGE)),
):
    return tag_services.update_tag(db, tag_id, request)


@tag_router.delete("/{tag_id}")
def delete_tag(
    tag_id: int,
    db: Session = Depends(get_db),
    current_user=Depends(require_permission(Perm.TAG_MANAGE)),
):
    return tag_services.delete_tag(db, tag_id)
