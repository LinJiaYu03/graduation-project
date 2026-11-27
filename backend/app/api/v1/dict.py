from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session

from app.core.deps import get_current_user, require_permission
from app.core.rbac import Perm
from app.db.database import get_db
from app.schemas.dict import (
    DictDataCreateRequest,
    DictDataUpdateRequest,
    DictTypeCreateRequest,
    DictTypeUpdateRequest,
)
from app.services import dict_services

dict_router = APIRouter()

ADMIN_DEPENDENCIES = [Depends(require_permission(Perm.RBAC_MANAGE))]


@dict_router.get(
    "/types", dependencies=ADMIN_DEPENDENCIES, summary="字典类型分页"
)
def list_dict_types(
    keyword: str | None = None,
    status: int | None = None,
    currentPage: int = 1,
    pageSize: int = 10,
    db: Session = Depends(get_db),
):
    return dict_services.list_dict_types(
        db, keyword, status, currentPage, pageSize
    )


@dict_router.get("/types/options", summary="启用中的字典类型选项")
def list_dict_type_options(
    db: Session = Depends(get_db),
    current_user=Depends(get_current_user),
):
    return dict_services.list_dict_type_options(db)


@dict_router.post("/types", dependencies=ADMIN_DEPENDENCIES, summary="新增字典类型")
def create_dict_type(
    request: DictTypeCreateRequest, db: Session = Depends(get_db)
):
    return dict_services.create_dict_type(db, request)


@dict_router.put(
    "/types/{dictTypeId}", dependencies=ADMIN_DEPENDENCIES, summary="更新字典类型"
)
def update_dict_type(
    dictTypeId: int,
    request: DictTypeUpdateRequest,
    db: Session = Depends(get_db),
):
    return dict_services.update_dict_type(db, dictTypeId, request)


@dict_router.delete(
    "/types/{dictTypeId}", dependencies=ADMIN_DEPENDENCIES, summary="删除字典类型"
)
def delete_dict_type(dictTypeId: int, db: Session = Depends(get_db)):
    return dict_services.delete_dict_type(db, dictTypeId)


@dict_router.get(
    "/data", dependencies=ADMIN_DEPENDENCIES, summary="字典数据分页"
)
def list_dict_data(
    dictTypeId: int | None = None,
    typeCode: str | None = None,
    keyword: str | None = None,
    currentPage: int = 1,
    pageSize: int = 10,
    db: Session = Depends(get_db),
):
    return dict_services.list_dict_data(
        db, dictTypeId, typeCode, keyword, currentPage, pageSize
    )


@dict_router.get("/data/by-code/{code}", summary="按编码获取启用中的字典数据")
def get_dict_by_code(
    code: str,
    db: Session = Depends(get_db),
    current_user=Depends(get_current_user),
):
    return dict_services.get_dict_by_code(db, code)


@dict_router.post("/data", dependencies=ADMIN_DEPENDENCIES, summary="新增字典数据")
def create_dict_data(
    request: DictDataCreateRequest, db: Session = Depends(get_db)
):
    return dict_services.create_dict_data(db, request)


@dict_router.put(
    "/data/{dictDataId}", dependencies=ADMIN_DEPENDENCIES, summary="更新字典数据"
)
def update_dict_data(
    dictDataId: int,
    request: DictDataUpdateRequest,
    db: Session = Depends(get_db),
):
    return dict_services.update_dict_data(db, dictDataId, request)


@dict_router.delete(
    "/data/{dictDataId}", dependencies=ADMIN_DEPENDENCIES, summary="删除字典数据"
)
def delete_dict_data(dictDataId: int, db: Session = Depends(get_db)):
    return dict_services.delete_dict_data(db, dictDataId)
