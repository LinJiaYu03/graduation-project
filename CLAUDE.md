# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## 项目概述

校园活动管理系统，仓库包含三个可独立运行的子项目：

| 目录 | 技术栈 | 说明 |
| --- | --- | --- |
| `backend/` | FastAPI + SQLAlchemy（同步）+ MySQL + Redis | REST API，统一前缀 `/api/v1` |
| `frontend/` | UniApp（Vue 3） | 微信小程序用户端，用 HBuilderX 构建 |
| `admin/` | Vue 3 + Vite + Element Plus | 后台管理端（基于 RuoYi-Vue3 模板精简） |

## 常用命令

### 后端 backend/

```powershell
# 必须在 backend/ 目录下启动：pydantic-settings 按当前工作目录读取 .env
cd backend
.venv\Scripts\python.exe -m uvicorn app.main:app --host 127.0.0.1 --port 8080 --reload --reload-dir app
```

- 依赖安装：`backend\.venv\Scripts\python.exe -m pip install -r backend\requirements.txt`
- 配置：`backend/.env`（已 gitignore）提供 `DATABASE_URL`、`REDIS_URL` 等；未配置时的默认值见 `backend/app/core/config.py`（本地 MySQL `test` 库、`redis://localhost:6379/0`）。Redis 用于刷新令牌轮换和登录失败锁定，联调时需要可用。
- 建表脚本：`backend/app/db/sql/graduation.sql`（只有表结构，无种子数据）。
- 仓库目前没有配置自动化测试和 lint（无 pytest / ruff / eslint）。

### 管理后台 admin/

```bash
cd admin
npm install
npm run dev          # http://localhost:3000，/dev-api 代理并重写到 http://127.0.0.1:8080/api/v1
npm run build:prod   # 生产构建到 dist/，接口前缀 /prod-api
npm run build:stage  # 预发布构建，接口前缀 /stage-api
```

开发代理使用 IPv4 `127.0.0.1`，避免 `localhost` 解析到 `::1` 导致后端连不上。

### 小程序端 frontend/

用 HBuilderX 打开 `frontend/` 运行或发行，没有 npm 构建脚本。接口地址在 `frontend/utils/request.js` 的 `BASE_URL`（当前 `http://localhost:8080/api/v1`）。`manifest.json`：uni AppID `__UNI__D37EE2B`，微信小程序 AppID `wx2caaaf47aead807a`。

### 部署

`backend/deploy.sh` 供宝塔 WebHook 调用：拉取 `dev` 分支 → 按需安装依赖 → 重启 uvicorn（默认 baota 模式）→ 请求 `/docs` 健康检查，失败自动回滚到上一提交。服务器路径、端口、重启方式在脚本顶部配置区。

## 后端架构

调用链：`api/v1/`（同步 `def` 路由）→ `services/`（业务逻辑，持有事务边界）→ `repositories/`（仅数据访问，不 commit）→ `models/` → MySQL。

- 路由模块统一挂载在 `/api/v1`：`/users`、`/activities`、`/activity-types`、`/clubs`、`/tags`、`/organizations`、`/rbac`、`/dicts`。
- 统一响应 `{code, message, success, data}`（`app/core/response.py`）。业务异常 `BizException`、`ValueError`、参数校验错误均由 `app/core/exceptions.py` 捕获，**HTTP 状态码一律为 200**，错误通过响应体 `code` 表达；前端按 `code` 判断。成功用 `success_response`，失败用 `error_response`。
- 分页结果放在 `data.page`：`{total, currentPage, pageSize, totalPage, records}`。
- 对外时间字段（`startTime`、`registrationStartTime` 等）都是 Unix 毫秒时间戳，转换在 `app/utils/time_util.py`；数据库存储 `DATETIME`。
- JSON 字段统一 camelCase：部分 Pydantic 模型用 `alias_generator=to_camel`，活动模块直接声明 camelCase 字段名；响应由各 `schemas/*.py` 的 `serialize_*` 手工拼装。
- 图片 URL 以逗号分隔字符串存库（`image_urls`），接口出入参使用数组。
- 日志：loguru 输出 JSON 到 stdout 和 `backend/logs/`（按天轮转，error/critical 单独文件）。`app/core/middleware.py` 的 `HttpMiddleware` 为每个请求生成 `request_id`（支持请求头 `X-Request-ID` 传入），并在响应头返回。

## 认证与权限

- JWT 双令牌（`app/core/security.py`）：access 30 分钟、refresh 7 天。access 携带用户 `token_version`（`ver`）和会话 `sid`；`get_current_user` 校验用户存在且版本一致——改密等场景递增 `token_version` 强制旧令牌失效。
- refresh 一次性使用：`consume_refresh_jti` 用 Redis `SET NX` 记录 `jti`，重放直接 401；登出把 refresh 的 `jti` 加入 Redis 黑名单。Redis 不可用时刷新/登出返回 503。
- 登录失败 5 次锁定 10 分钟（Redis，`app/core/login_guard.py`，返回 429）。
- RBAC：`user_role → role → role_permission → permission`。`user_role.club_id = 0` 表示全局角色，非 0 表示该角色只作用于对应社团。角色码：`ADMIN`、`CLUB_MANAGER`、`USER`；权限码常量集中在 `app/core/rbac.py` 的 `Perm`。
- 鉴权方式：路由级 `require_permission(code)` 只校验全局权限；涉及社团的操作在 service 内用 `assert_permission(db, user, code, club_id=...)` 校验（全局角色 + 该社团角色）。`club_member` 没有 `is_manager` 字段，管理员身份以 `user_role` 为准；创建社团会自动给创建者写入该社团的 `CLUB_MANAGER` 角色和有效成员记录。

## 核心业务规则

- 活动审核状态与展示状态分离：库中只有 `activity.audit_status`（0 待审核 / 1 已通过 / 2 已拒绝）和 `is_published`。展示状态由 `app/schemas/activity.py:derive_activity_status` 按时间窗推导：审核中 / 已拒绝 / 等待中 / 报名中 / 进行中 / 已结束。
- 新建活动为待审核且未上架；审核通过后需调用 `PUT /activities/{id}/publish-status` 单独上架；编辑活动会重置为待审核并清空审核信息。
- 报名：活动必须审核通过且上架、当前处于报名时间窗内；`need_audit=true` 时报名记录为 `待审核`，否则直接 `已通过`；人数上限只统计 `已通过` 的报名。
- 报名状态是字符串：`待审核` / `已通过` / `已拒绝`（不是数字）。
- 签到：需要 `已通过` 的报名、活动审核通过且上架、当前处于 `startTime ~ endTime` 内，并扫描有效二维码（二维码内容为 JSON，含 `activityId` / `timestamp` / `expiresIn`，默认 60 秒过期）；用条件 UPDATE 防止重复签到。
- 评价：活动结束后才能评价，要求报名已通过且已签到，每人一次；评分 0–5，写入 `activity_registration.score`。
- 社团：加入一律提交申请（`club_member.status` 0 待审核 / 1 正常 / 2 已拒绝），由拥有 `club:member:audit` 权限的社团管理员审核；被拒后可重新申请。创建社团者自动成为成员并获得该社团管理员角色。
- 其它模块：活动类型、标签、字典（`dict_type` + `dict_data`）、组织架构，均按相同的 router → service → model 分层实现。

## 管理后台 admin/

- 基于 RuoYi-Vue3 精简版（Pinia、Element Plus、SVG 图标、`v-hasPermi` 指令）。
- `src/router/index.js` 中 `constantRoutes` 是固定页面，`adminRoutes` 是业务菜单；登录后 `src/permission.js` 与 `src/store/modules/permission.js` 按 `/rbac/me` 返回的权限码过滤菜单（如 `user:view`、`club:view`，字典页使用 `rbac:manage`）。
- axios 封装在 `src/utils/request.js`：baseURL 来自 `VITE_APP_BASE_API`（开发环境 `/dev-api` 由 Vite 重写为 `/api/v1`）；按响应体 `code` 处理 401（重新登录）、500、601 等。
- access token / refresh token 存在 Cookie（`src/utils/auth.js`）。登录调用 `/users/login`，用户信息由 `/users/profile` 与 `/rbac/me` 合并。
- 现有页面：用户管理、社团管理、字典管理。新增页面需同时添加 `adminRoutes` 路由、`src/api/` 请求封装，并在路由 `meta.permissions` 声明权限码。

## 小程序端 frontend/

- 页面注册在 `pages.json`，底部 tab 使用自定义组件 `custom-tabbar`。
- `main.js` 为 `navigateTo` / `redirectTo` / `switchTab` / `reLaunch` / `navigateBack` 注册登录拦截器；首页、活动、登录、注册、个人页在免登录白名单中。
- `utils/request.js` 统一携带 Bearer token；收到业务码 401 时用 refreshToken 换新令牌并重试一次（并发 401 只刷新一次），失败则清空本地登录态并 `reLaunch` 到登录页。
- 用户状态用 Pinia（`stores/user.js`），通过 `pinia-plugin-persistedstate` 持久化到 uni storage。
- 接口封装在 `api/{activity,club,user}/index.js`，新增接口时同步补充。

## 修改约定

- 新增后端接口：在 `api/v1/` 注册路由，逻辑写进 `services/` 并返回 `success_response` / `error_response`；参数错误用 `raise ValueError`，业务错误用 `raise BizException(code, msg)`。
- service 负责 `db.commit()`，repository 不提交事务。
- 修改数据模型后同步更新 `backend/app/db/sql/graduation.sql`。
- 管理后台请求后端时保留 `/api/v1` 前缀（开发代理已把 `/dev-api` 重写为 `/api/v1`）。
