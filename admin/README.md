# 校园活动管理系统 · 后台管理端

基于 Vue 3 + Vite + Element Plus 构建的校园活动管理系统后台管理端，接口由 FastAPI 后端提供。

## 功能模块

- 用户管理：用户列表、全局角色分配、用户删除
- 社团管理：社团信息维护、成员管理、加入申请审核
- 字典管理：系统字典数据维护

## 开发与构建

```bash
npm install
npm run dev          # 本地开发，默认 http://localhost:3000
npm run build:prod   # 生产环境构建
npm run build:stage  # 预发布环境构建
```

环境变量分别位于 `.env.development`、`.env.staging`、`.env.production`。
