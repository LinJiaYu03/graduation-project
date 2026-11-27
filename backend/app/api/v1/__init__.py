from fastapi import APIRouter

from .activity import activity_router
from .activity_type import activity_type_router
from .club import club_router
from .dict import dict_router
from .organization import organization_router
from .rbac import rbac_router
from .tag import tag_router
from .user import user_router

v1_router = APIRouter()

v1_router.include_router(user_router, prefix="/users", tags=["用户模块"])
v1_router.include_router(activity_router, prefix="/activities", tags=["活动模块"])
v1_router.include_router(
    activity_type_router, prefix="/activity-types", tags=["活动类型"]
)
v1_router.include_router(club_router, prefix="/clubs", tags=["社团模块"])
v1_router.include_router(tag_router, prefix="/tags", tags=["标签模块"])
v1_router.include_router(
    organization_router, prefix="/organizations", tags=["组织架构"]
)
v1_router.include_router(rbac_router, prefix="/rbac", tags=["权限管理"])
v1_router.include_router(dict_router, prefix="/dicts", tags=["字典管理"])

__all__ = ["v1_router"]
