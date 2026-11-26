from sqlalchemy.orm import Session

from app.core.response import success_response
from app.models.activity import Activity
from app.models.activity_type import ActivityType
from app.schemas.activity_type import (
    ActivityTypeCreateRequest,
    ActivityTypeUpdateRequest,
    serialize_activity_type,
)


def has_text(v) -> bool:
    return v is not None and str(v).strip() != ""


def resolve_activity_type_id(db: Session, type_id: int | None) -> int | None:
    """校验活动类型可用并返回类型ID；None/0 表示不选择类型。"""
    if not type_id:
        return None
    activity_type = (
        db.query(ActivityType).filter(ActivityType.id == type_id).first()
    )
    if activity_type is None:
        raise ValueError("活动类型不存在")
    if activity_type.status != 1:
        raise ValueError("活动类型已停用，请重新选择")
    return activity_type.id


def _get_activity_type(db: Session, type_id: int) -> ActivityType:
    activity_type = (
        db.query(ActivityType).filter(ActivityType.id == type_id).first()
    )
    if activity_type is None:
        raise ValueError("活动类型不存在")
    return activity_type


def _validate_duplicate_name(
    db: Session, name: str, exclude_id: int | None = None
) -> None:
    query = db.query(ActivityType).filter(ActivityType.name == name)
    if exclude_id is not None:
        query = query.filter(ActivityType.id != exclude_id)
    if query.first() is not None:
        raise ValueError("已存在同名活动类型")


def get_activity_type_list(db: Session):
    types = (
        db.query(ActivityType)
        .order_by(ActivityType.sort.asc(), ActivityType.id.asc())
        .all()
    )
    return success_response(
        data={"list": [serialize_activity_type(t) for t in types]},
        message="查询成功",
    )


def create_activity_type(db: Session, request: ActivityTypeCreateRequest):
    if not has_text(request.name):
        raise ValueError("活动类型名称不能为空")

    name = request.name.strip()
    _validate_duplicate_name(db, name)

    activity_type = ActivityType(
        name=name,
        sort=request.sort or 0,
        status=request.status if request.status is not None else 1,
    )
    db.add(activity_type)
    db.commit()
    db.refresh(activity_type)
    return success_response(
        data={"activityType": serialize_activity_type(activity_type)},
        message="创建活动类型成功",
    )


def update_activity_type(
    db: Session, type_id: int, request: ActivityTypeUpdateRequest
):
    activity_type = _get_activity_type(db, type_id)

    name = activity_type.name
    if has_text(request.name):
        name = request.name.strip()
    _validate_duplicate_name(db, name, exclude_id=activity_type.id)

    activity_type.name = name
    if request.sort is not None:
        activity_type.sort = request.sort
    if request.status is not None:
        activity_type.status = request.status

    db.commit()
    db.refresh(activity_type)
    return success_response(
        data={"activityType": serialize_activity_type(activity_type)},
        message="更新活动类型成功",
    )


def delete_activity_type(db: Session, type_id: int):
    activity_type = _get_activity_type(db, type_id)

    if db.query(Activity).filter(Activity.type_id == activity_type.id).count() > 0:
        raise ValueError("该类型已被活动使用，请停用代替删除")

    db.delete(activity_type)
    db.commit()
    return success_response(message="删除活动类型成功")
