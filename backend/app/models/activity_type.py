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


class ActivityType(Base):
    """活动类型表"""

    __tablename__ = "activity_type"
    __table_args__ = (
        UniqueConstraint("name", name="uk_activity_type_name"),
        Index("idx_activity_type_status_sort", "status", "sort"),
    )

    id = Column(BigInteger, primary_key=True, autoincrement=True)
    name = Column(String(50), nullable=False)
    sort = Column(Integer, nullable=False, server_default=text("0"))
    status = Column(Integer, nullable=False, server_default=text("1"))
    create_time = Column(DateTime, server_default=text("CURRENT_TIMESTAMP"))
    update_time = Column(DateTime, server_default=text("CURRENT_TIMESTAMP"))
