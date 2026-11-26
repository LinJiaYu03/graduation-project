from typing import Optional

from pydantic import BaseModel


class ActivityTypeCreateRequest(BaseModel):
    name: Optional[str] = None
    sort: Optional[int] = 0
    status: Optional[int] = 1


class ActivityTypeUpdateRequest(BaseModel):
    name: Optional[str] = None
    sort: Optional[int] = None
    status: Optional[int] = None


def serialize_activity_type(t) -> dict:
    return {
        "id": t.id,
        "name": t.name,
        "sort": t.sort,
        "status": t.status,
        "createTime": t.create_time,
        "updateTime": t.update_time,
    }
