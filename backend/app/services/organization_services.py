from sqlalchemy.orm import Session

from app.core.response import success_response
from app.models.organization import Organization
from app.schemas.organization import (
    OrganizationCreateRequest,
    OrganizationUpdateRequest,
    serialize_organization,
)


def has_text(v) -> bool:
    return v is not None and str(v).strip() != ""


def _get_organization(db: Session, org_id: int) -> Organization:
    org = db.query(Organization).filter(Organization.id == org_id).first()
    if org is None:
        raise ValueError("组织不存在")
    return org


def _validate_level(level: int) -> None:
    if level not in (1, 2, 3):
        raise ValueError("组织层级只能为1(学校)、2(学院)、3(班级)")


def _validate_parent(
    db: Session, level: int, parent_id: int, exclude_id: int | None = None
) -> None:
    """校验父子层级：学校为顶级，学院挂学校，班级挂学院。"""
    if level == 1:
        if parent_id != 0:
            raise ValueError("学校为顶级组织，父级必须为0")
        return

    if not parent_id:
        raise ValueError("请选择父级组织")

    parent = db.query(Organization).filter(Organization.id == parent_id).first()
    if parent is None:
        raise ValueError("父级组织不存在")
    if exclude_id is not None and parent.id == exclude_id:
        raise ValueError("父级组织不能是自身")
    if parent.level != level - 1:
        raise ValueError("父级组织层级不正确")


def _validate_duplicate_name(
    db: Session, parent_id: int, name: str, exclude_id: int | None = None
) -> None:
    query = db.query(Organization).filter(
        Organization.parent_id == parent_id, Organization.name == name
    )
    if exclude_id is not None:
        query = query.filter(Organization.id != exclude_id)
    if query.first() is not None:
        raise ValueError("同一父级下已存在同名组织")


def _build_tree(orgs: list[Organization]) -> list[dict]:
    nodes: dict[int, dict] = {}
    for org in orgs:
        item = serialize_organization(org)
        item["children"] = []
        nodes[org.id] = item

    tree: list[dict] = []
    for org in orgs:
        node = nodes[org.id]
        parent = nodes.get(org.parent_id)
        if parent is None:
            tree.append(node)
        else:
            parent["children"].append(node)
    return tree


def get_organization_tree(db: Session):
    orgs = (
        db.query(Organization)
        .order_by(Organization.sort.asc(), Organization.id.asc())
        .all()
    )
    return success_response(data={"tree": _build_tree(orgs)}, message="查询成功")


def create_organization(db: Session, request: OrganizationCreateRequest):
    if not has_text(request.name):
        raise ValueError("组织名称不能为空")
    if request.level is None:
        raise ValueError("请选择组织层级")
    _validate_level(request.level)

    name = request.name.strip()
    parent_id = request.parentId or 0
    _validate_parent(db, request.level, parent_id)
    _validate_duplicate_name(db, parent_id, name)

    org = Organization(
        name=name,
        parent_id=parent_id,
        level=request.level,
        sort=request.sort or 0,
        status=request.status if request.status is not None else 1,
    )
    db.add(org)
    db.commit()
    db.refresh(org)
    return success_response(
        data={"organization": serialize_organization(org)}, message="创建组织成功"
    )


def update_organization(
    db: Session, org_id: int, request: OrganizationUpdateRequest
):
    org = _get_organization(db, org_id)

    parent_id = org.parent_id
    if request.parentId is not None:
        parent_id = request.parentId
        _validate_parent(db, org.level, parent_id, exclude_id=org.id)

    name = org.name
    if has_text(request.name):
        name = request.name.strip()
    _validate_duplicate_name(db, parent_id, name, exclude_id=org.id)

    org.parent_id = parent_id
    org.name = name
    if request.sort is not None:
        org.sort = request.sort
    if request.status is not None:
        org.status = request.status

    db.commit()
    db.refresh(org)
    return success_response(
        data={"organization": serialize_organization(org)}, message="更新组织成功"
    )


def delete_organization(db: Session, org_id: int):
    org = _get_organization(db, org_id)
    if db.query(Organization).filter(Organization.parent_id == org.id).count() > 0:
        raise ValueError("存在下级组织，请先删除下级组织")

    db.delete(org)
    db.commit()
    return success_response(message="删除组织成功")
