from typing import Optional

from pydantic import BaseModel


class DictTypeCreateRequest(BaseModel):
    name: Optional[str] = None
    code: Optional[str] = None
    status: Optional[int] = 1
    remark: Optional[str] = None


class DictTypeUpdateRequest(BaseModel):
    name: Optional[str] = None
    code: Optional[str] = None
    status: Optional[int] = None
    remark: Optional[str] = None


class DictDataCreateRequest(BaseModel):
    dictTypeId: Optional[int] = None
    label: Optional[str] = None
    dictValue: Optional[str] = None
    sort: Optional[int] = 0
    status: Optional[int] = 1
    remark: Optional[str] = None


class DictDataUpdateRequest(BaseModel):
    dictTypeId: Optional[int] = None
    label: Optional[str] = None
    dictValue: Optional[str] = None
    sort: Optional[int] = None
    status: Optional[int] = None
    remark: Optional[str] = None


def serialize_dict_type(t) -> dict:
    return {
        "id": t.id,
        "name": t.name,
        "code": t.code,
        "status": t.status,
        "remark": t.remark,
        "createTime": t.create_time,
        "updateTime": t.update_time,
    }


def serialize_dict_data(d) -> dict:
    return {
        "id": d.id,
        "dictTypeId": d.dict_type_id,
        "label": d.label,
        "dictValue": d.dict_value,
        "sort": d.sort,
        "status": d.status,
        "remark": d.remark,
        "createTime": d.create_time,
        "updateTime": d.update_time,
    }
