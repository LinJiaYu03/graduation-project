from sqlalchemy.orm import Session

from app.core.response import success_response
from app.models.tag import ActivityTag, Tag
from app.schemas.tag import TagCreateRequest, TagUpdateRequest, serialize_tag


def has_text(v) -> bool:
    return v is not None and str(v).strip() != ""


def load_activity_tags(
    db: Session, activity_ids: list[int]
) -> dict[int, list[dict]]:
    """批量加载活动标签，返回 {activity_id: [{id, name}]}。"""
    ids = [i for i in (activity_ids or []) if i is not None]
    if not ids:
        return {}

    rows = (
        db.query(ActivityTag.activity_id, Tag.id, Tag.name)
        .join(Tag, Tag.id == ActivityTag.tag_id)
        .filter(ActivityTag.activity_id.in_(ids))
        .order_by(Tag.sort.asc(), Tag.id.asc())
        .all()
    )

    result: dict[int, list[dict]] = {}
    for activity_id, tag_id, tag_name in rows:
        result.setdefault(activity_id, []).append(
            {"id": tag_id, "name": tag_name}
        )
    return result


def set_activity_tags(
    db: Session, activity_id: int, tag_ids: list[int] | None
) -> None:
    """整体替换活动标签；tag_ids 为空表示清空。"""
    unique_ids = list(dict.fromkeys(tag_ids or []))

    if unique_ids:
        tags = db.query(Tag).filter(Tag.id.in_(unique_ids)).all()
        if len(tags) != len(unique_ids):
            raise ValueError("存在无效标签")
        disabled = [t.name for t in tags if t.status != 1]
        if disabled:
            raise ValueError("标签已停用：" + "、".join(disabled))

    db.query(ActivityTag).filter(
        ActivityTag.activity_id == activity_id
    ).delete(synchronize_session=False)
    db.flush()

    for tag_id in unique_ids:
        db.add(ActivityTag(activity_id=activity_id, tag_id=tag_id))


def get_tag_options(db: Session):
    tags = (
        db.query(Tag)
        .filter(Tag.status == 1)
        .order_by(Tag.sort.asc(), Tag.id.asc())
        .all()
    )
    return success_response(
        data={
            "tags": [
                {"id": t.id, "name": t.name, "sort": t.sort} for t in tags
            ]
        },
        message="查询成功",
    )


def list_tags(db: Session):
    tags = db.query(Tag).order_by(Tag.sort.asc(), Tag.id.asc()).all()
    return success_response(
        data={"tags": [serialize_tag(t) for t in tags]},
        message="查询成功",
    )


def create_tag(db: Session, request: TagCreateRequest):
    if not has_text(request.name):
        raise ValueError("标签名称不能为空")

    name = request.name.strip()
    if db.query(Tag).filter(Tag.name == name).first() is not None:
        raise ValueError("标签名称已存在")

    tag = Tag(
        name=name,
        sort=request.sort or 0,
        status=request.status if request.status is not None else 1,
    )
    db.add(tag)
    db.commit()
    db.refresh(tag)
    return success_response(data={"tag": serialize_tag(tag)}, message="创建标签成功")


def update_tag(db: Session, tag_id: int, request: TagUpdateRequest):
    tag = db.query(Tag).filter(Tag.id == tag_id).first()
    if tag is None:
        raise ValueError("标签不存在")

    if has_text(request.name):
        name = request.name.strip()
        duplicate = (
            db.query(Tag)
            .filter(Tag.name == name, Tag.id != tag.id)
            .first()
        )
        if duplicate is not None:
            raise ValueError("标签名称已存在")
        tag.name = name
    if request.sort is not None:
        tag.sort = request.sort
    if request.status is not None:
        tag.status = request.status

    db.commit()
    db.refresh(tag)
    return success_response(data={"tag": serialize_tag(tag)}, message="更新标签成功")


def delete_tag(db: Session, tag_id: int):
    tag = db.query(Tag).filter(Tag.id == tag_id).first()
    if tag is None:
        raise ValueError("标签不存在")
    if db.query(ActivityTag).filter(ActivityTag.tag_id == tag_id).count() > 0:
        raise ValueError("标签已被活动使用，请停用代替删除")

    db.delete(tag)
    db.commit()
    return success_response(message="删除标签成功")
