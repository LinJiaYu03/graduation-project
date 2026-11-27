from sqlalchemy import or_
from sqlalchemy.orm import Session

from app.core.response import page_result, success_response
from app.models.dict import DictData, DictType
from app.repositories.base import BaseRepository
from app.schemas.dict import (
    DictDataCreateRequest,
    DictDataUpdateRequest,
    DictTypeCreateRequest,
    DictTypeUpdateRequest,
    serialize_dict_data,
    serialize_dict_type,
)


def has_text(v) -> bool:
    return v is not None and str(v).strip() != ""


def page_params(page, page_size) -> tuple[int, int]:
    current = page if page and page > 0 else 1
    size = page_size if page_size and page_size > 0 else 10
    return current, size


def get_dict_type(db: Session, dict_type_id: int) -> DictType:
    dict_type = db.query(DictType).filter(DictType.id == dict_type_id).first()
    if dict_type is None:
        raise ValueError("字典类型不存在")
    return dict_type


def list_dict_types(db: Session, keyword, status, page, page_size) -> dict:
    current, size = page_params(page, page_size)
    query = db.query(DictType)
    if has_text(keyword):
        kw = f"%{keyword.strip()}%"
        query = query.filter(
            or_(DictType.name.like(kw), DictType.code.like(kw))
        )
    if status is not None:
        query = query.filter(DictType.status == status)

    total, records = BaseRepository(db, DictType).paginate_query(
        query, current, size, DictType.id.asc()
    )
    return success_response(
        data={
            "page": page_result(
                total, current, size, [serialize_dict_type(r) for r in records]
            )
        },
        message="查询成功",
    )


def list_dict_type_options(db: Session) -> dict:
    rows = (
        db.query(DictType)
        .filter(DictType.status == 1)
        .order_by(DictType.id.asc())
        .all()
    )
    return success_response(
        data={"items": [serialize_dict_type(r) for r in rows]},
        message="查询成功",
    )


def create_dict_type(db: Session, request: DictTypeCreateRequest) -> dict:
    if not has_text(request.name) or not has_text(request.code):
        raise ValueError("字典名称和编码不能为空")

    name = request.name.strip()
    code = request.code.strip()
    if db.query(DictType).filter(DictType.code == code).first() is not None:
        raise ValueError("字典类型编码已存在")

    dict_type = DictType(
        name=name,
        code=code,
        status=request.status if request.status is not None else 1,
        remark=request.remark,
    )
    db.add(dict_type)
    db.commit()
    db.refresh(dict_type)
    return success_response(
        data={"dictType": serialize_dict_type(dict_type)}, message="创建字典类型成功"
    )


def update_dict_type(
    db: Session, dict_type_id: int, request: DictTypeUpdateRequest
) -> dict:
    dict_type = get_dict_type(db, dict_type_id)

    if has_text(request.name):
        dict_type.name = request.name.strip()
    if has_text(request.code):
        code = request.code.strip()
        duplicate = (
            db.query(DictType)
            .filter(DictType.code == code, DictType.id != dict_type.id)
            .first()
        )
        if duplicate is not None:
            raise ValueError("字典类型编码已存在")
        dict_type.code = code
    if request.status is not None:
        dict_type.status = request.status
    if request.remark is not None:
        dict_type.remark = request.remark

    db.commit()
    db.refresh(dict_type)
    return success_response(
        data={"dictType": serialize_dict_type(dict_type)}, message="更新字典类型成功"
    )


def delete_dict_type(db: Session, dict_type_id: int) -> dict:
    dict_type = get_dict_type(db, dict_type_id)
    db.delete(dict_type)
    db.commit()
    return success_response(message="删除字典类型成功")


def list_dict_data(
    db: Session, dict_type_id, type_code, keyword, page, page_size
) -> dict:
    if dict_type_id is None and has_text(type_code):
        dict_type = (
            db.query(DictType)
            .filter(DictType.code == type_code.strip())
            .first()
        )
        if dict_type is None:
            raise ValueError("字典类型不存在")
        dict_type_id = dict_type.id
    if dict_type_id is None:
        raise ValueError("请指定字典类型")

    get_dict_type(db, dict_type_id)
    current, size = page_params(page, page_size)
    query = db.query(DictData).filter(DictData.dict_type_id == dict_type_id)
    if has_text(keyword):
        kw = f"%{keyword.strip()}%"
        query = query.filter(
            or_(DictData.label.like(kw), DictData.dict_value.like(kw))
        )

    total, records = BaseRepository(db, DictData).paginate_query(
        query, current, size, DictData.sort.asc()
    )
    return success_response(
        data={
            "page": page_result(
                total, current, size, [serialize_dict_data(r) for r in records]
            )
        },
        message="查询成功",
    )


def get_dict_by_code(db: Session, code: str) -> dict:
    dict_type = (
        db.query(DictType)
        .filter(DictType.code == code, DictType.status == 1)
        .first()
    )
    if dict_type is None:
        raise ValueError("字典类型不存在或已停用")

    rows = (
        db.query(DictData)
        .filter(DictData.dict_type_id == dict_type.id, DictData.status == 1)
        .order_by(DictData.sort.asc(), DictData.id.asc())
        .all()
    )
    return success_response(
        data={
            "dictType": serialize_dict_type(dict_type),
            "items": [serialize_dict_data(r) for r in rows],
        },
        message="查询成功",
    )


def create_dict_data(db: Session, request: DictDataCreateRequest) -> dict:
    if request.dictTypeId is None:
        raise ValueError("字典类型不能为空")
    if not has_text(request.label) or not has_text(request.dictValue):
        raise ValueError("字典标签和键值不能为空")

    dict_type = get_dict_type(db, request.dictTypeId)
    dict_value = request.dictValue.strip()
    duplicate = (
        db.query(DictData)
        .filter(
            DictData.dict_type_id == dict_type.id,
            DictData.dict_value == dict_value,
        )
        .first()
    )
    if duplicate is not None:
        raise ValueError("该字典类型下键值已存在")

    dict_data = DictData(
        dict_type_id=dict_type.id,
        label=request.label.strip(),
        dict_value=dict_value,
        sort=request.sort or 0,
        status=request.status if request.status is not None else 1,
        remark=request.remark,
    )
    db.add(dict_data)
    db.commit()
    db.refresh(dict_data)
    return success_response(
        data={"dictData": serialize_dict_data(dict_data)}, message="创建字典数据成功"
    )


def update_dict_data(
    db: Session, dict_data_id: int, request: DictDataUpdateRequest
) -> dict:
    dict_data = db.query(DictData).filter(DictData.id == dict_data_id).first()
    if dict_data is None:
        raise ValueError("字典数据不存在")

    target_type_id = dict_data.dict_type_id
    if request.dictTypeId is not None:
        target_type_id = get_dict_type(db, request.dictTypeId).id

    target_value = dict_data.dict_value
    if has_text(request.dictValue):
        target_value = request.dictValue.strip()

    if (
        target_type_id != dict_data.dict_type_id
        or target_value != dict_data.dict_value
    ):
        duplicate = (
            db.query(DictData)
            .filter(
                DictData.dict_type_id == target_type_id,
                DictData.dict_value == target_value,
                DictData.id != dict_data.id,
            )
            .first()
        )
        if duplicate is not None:
            raise ValueError("该字典类型下键值已存在")

    dict_data.dict_type_id = target_type_id
    dict_data.dict_value = target_value
    if has_text(request.label):
        dict_data.label = request.label.strip()
    if request.sort is not None:
        dict_data.sort = request.sort
    if request.status is not None:
        dict_data.status = request.status
    if request.remark is not None:
        dict_data.remark = request.remark

    db.commit()
    db.refresh(dict_data)
    return success_response(
        data={"dictData": serialize_dict_data(dict_data)}, message="更新字典数据成功"
    )


def delete_dict_data(db: Session, dict_data_id: int) -> dict:
    dict_data = db.query(DictData).filter(DictData.id == dict_data_id).first()
    if dict_data is None:
        raise ValueError("字典数据不存在")
    db.delete(dict_data)
    db.commit()
    return success_response(message="删除字典数据成功")
