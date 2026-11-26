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


class Tag(Base):
    __tablename__ = "tag"
    __table_args__ = (
        UniqueConstraint("name", name="uk_tag_name"),
        Index("idx_tag_status_sort", "status", "sort"),
    )

    id = Column(BigInteger, primary_key=True, autoincrement=True)
    name = Column(String(50), nullable=False)
    sort = Column(Integer, nullable=False, default=0)
    status = Column(Integer, nullable=False, default=1)
    create_time = Column(DateTime, server_default=text("CURRENT_TIMESTAMP"))
    update_time = Column(DateTime, server_default=text("CURRENT_TIMESTAMP"))


class ActivityTag(Base):
    __tablename__ = "activity_tag"
    __table_args__ = (
        UniqueConstraint("activity_id", "tag_id", name="uk_activity_tag"),
        Index("idx_activity_tag_tag", "tag_id"),
    )

    id = Column(BigInteger, primary_key=True, autoincrement=True)
    activity_id = Column(BigInteger, nullable=False)
    tag_id = Column(BigInteger, nullable=False)
    create_time = Column(DateTime, server_default=text("CURRENT_TIMESTAMP"))
