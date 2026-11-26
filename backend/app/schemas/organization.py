from typing import Optional

from pydantic import BaseModel

LEVEL_NAMES = {1: "学校", 2: "学院", 3: "班级"}


class OrganizationCreateRequest(BaseModel):
    name: Optional[str] = None
    parentId: Optional[int] = 0
    level: Optional[int] = None
    sort: Optional[int] = 0
    status: Optional[int] = 1


class OrganizationUpdateRequest(BaseModel):
    name: Optional[str] = None
    parentId: Optional[int] = None
    sort: Optional[int] = None
    status: Optional[int] = None


def serialize_organization(o) -> dict:
    return {
        "id": o.id,
        "parentId": o.parent_id,
        "name": o.name,
        "level": o.level,
        "levelName": LEVEL_NAMES.get(o.level),
        "sort": o.sort,
        "status": o.status,
        "createTime": o.create_time,
        "updateTime": o.update_time,
    }
