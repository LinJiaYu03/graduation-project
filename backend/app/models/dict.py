from sqlalchemy import (
    BigInteger,
    Column,
    DateTime,
    Integer,
    String,
    UniqueConstraint,
    text,
)

from app.db.database import Base


class DictType(Base):
    __tablename__ = "dict_type"
    __table_args__ = (UniqueConstraint("code", name="uk_dict_type_code"),)

    id = Column(BigInteger, primary_key=True, autoincrement=True)
    name = Column(String(100), nullable=False)
    code = Column(String(100), nullable=False)
    status = Column(Integer, nullable=False, default=1, server_default=text("1"))
    remark = Column(String(500))
    create_time = Column(DateTime, server_default=text("CURRENT_TIMESTAMP"))
    update_time = Column(DateTime, server_default=text("CURRENT_TIMESTAMP"))


class DictData(Base):
    __tablename__ = "dict_data"
    __table_args__ = (
        UniqueConstraint(
            "dict_type_id", "dict_value", name="uk_dict_data_type_value"
        ),
    )

    id = Column(BigInteger, primary_key=True, autoincrement=True)
    dict_type_id = Column(BigInteger, nullable=False)
    label = Column(String(100), nullable=False)
    dict_value = Column(String(100), nullable=False)
    sort = Column(Integer, nullable=False, default=0, server_default=text("0"))
    status = Column(Integer, nullable=False, default=1, server_default=text("1"))
    remark = Column(String(500))
    create_time = Column(DateTime, server_default=text("CURRENT_TIMESTAMP"))
    update_time = Column(DateTime, server_default=text("CURRENT_TIMESTAMP"))
