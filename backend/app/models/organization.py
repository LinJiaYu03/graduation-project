from sqlalchemy import (
    BigInteger,
    Column,
    DateTime,
    Index,
    Integer,
    String,
    UniqueConstraint,
    text,
)

from app.db.database import Base


class Organization(Base):
    """组织表：层级 1-学校、2-学院、3-班级"""

    __tablename__ = "organization"
    __table_args__ = (
        UniqueConstraint("parent_id", "name", name="uk_org_parent_name"),
        Index("idx_org_level_sort", "level", "sort"),
    )

    id = Column(BigInteger, primary_key=True, autoincrement=True)
    parent_id = Column(BigInteger, nullable=False, server_default=text("0"))
    name = Column(String(100), nullable=False)
    level = Column(Integer, nullable=False)
    sort = Column(Integer, nullable=False, server_default=text("0"))
    status = Column(Integer, nullable=False, server_default=text("1"))
    create_time = Column(DateTime, server_default=text("CURRENT_TIMESTAMP"))
    update_time = Column(DateTime, server_default=text("CURRENT_TIMESTAMP"))
