from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session

from app.core.deps import require_permission
from app.core.rbac import Perm
from app.db.database import get_db
from app.schemas.organization import (
    OrganizationCreateRequest,
    OrganizationUpdateRequest,
)
from app.services import organization_services

organization_router = APIRouter()


@organization_router.get("/tree")
def get_organization_tree(db: Session = Depends(get_db)):
    return organization_services.get_organization_tree(db)


@organization_router.post("")
def create_organization(
    request: OrganizationCreateRequest,
    db: Session = Depends(get_db),
    current_user=Depends(require_permission(Perm.ORG_MANAGE)),
):
    return organization_services.create_organization(db, request)


@organization_router.put("/{orgId}")
def update_organization(
    orgId: int,
    request: OrganizationUpdateRequest,
    db: Session = Depends(get_db),
    current_user=Depends(require_permission(Perm.ORG_MANAGE)),
):
    return organization_services.update_organization(db, orgId, request)


@organization_router.delete("/{orgId}")
def delete_organization(
    orgId: int,
    db: Session = Depends(get_db),
    current_user=Depends(require_permission(Perm.ORG_MANAGE)),
):
    return organization_services.delete_organization(db, orgId)
