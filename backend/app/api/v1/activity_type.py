from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session

from app.core.deps import require_permission
from app.core.rbac import Perm
from app.db.database import get_db
from app.schemas.activity_type import (
    ActivityTypeCreateRequest,
    ActivityTypeUpdateRequest,
)
from app.services import activity_type_services

activity_type_router = APIRouter()


@activity_type_router.get("")
def get_activity_type_list(db: Session = Depends(get_db)):
    return activity_type_services.get_activity_type_list(db)


@activity_type_router.post("")
def create_activity_type(
    request: ActivityTypeCreateRequest,
    db: Session = Depends(get_db),
    current_user=Depends(require_permission(Perm.ACTIVITY_TYPE_MANAGE)),
):
    return activity_type_services.create_activity_type(db, request)


@activity_type_router.put("/{typeId}")
def update_activity_type(
    typeId: int,
    request: ActivityTypeUpdateRequest,
    db: Session = Depends(get_db),
    current_user=Depends(require_permission(Perm.ACTIVITY_TYPE_MANAGE)),
):
    return activity_type_services.update_activity_type(db, typeId, request)


@activity_type_router.delete("/{typeId}")
def delete_activity_type(
    typeId: int,
    db: Session = Depends(get_db),
    current_user=Depends(require_permission(Perm.ACTIVITY_TYPE_MANAGE)),
):
    return activity_type_services.delete_activity_type(db, typeId)
