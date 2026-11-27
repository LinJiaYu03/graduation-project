<template>
  <div class="app-container home">
    <el-card shadow="never" class="welcome-card">
      <div class="welcome">
        <div>
          <h2>校园活动管理系统</h2>
          <p>后台管理端 · 用户与社团管理</p>
        </div>
        <el-tag type="success" effect="plain">系统运行正常</el-tag>
      </div>
    </el-card>

    <el-row :gutter="20" class="quick-row">
      <el-col :xs="24" :sm="12" :lg="8" v-for="item in menus" :key="item.path">
        <el-card shadow="hover" class="quick-card" @click="router.push(item.path)">
          <svg-icon :icon-class="item.icon" class="quick-icon" />
          <div>
            <div class="quick-title">{{ item.title }}</div>
            <div class="quick-desc">{{ item.desc }}</div>
          </div>
        </el-card>
      </el-col>
    </el-row>

    <el-card shadow="never" class="info-card">
      <template #header>
        <span>系统信息</span>
      </template>
      <el-descriptions :column="3">
        <el-descriptions-item label="前端框架">Vue 3 + Element Plus</el-descriptions-item>
        <el-descriptions-item label="后端框架">FastAPI + SQLAlchemy</el-descriptions-item>
        <el-descriptions-item label="当前用户">{{ userStore.nickName }}</el-descriptions-item>
      </el-descriptions>
    </el-card>
  </div>
</template>

<script setup name="Index">
import useUserStore from '@/store/modules/user'

const router = useRouter()
const userStore = useUserStore()

const allMenus = [
  {
    path: '/user/list',
    title: '用户管理',
    desc: '查看用户列表、分配全局角色、删除用户',
    icon: 'user',
    permission: 'user:view'
  },
  {
    path: '/campus/club',
    title: '社团管理',
    desc: '查看社团成员、审核加入申请、设置管理员',
    icon: 'peoples',
    permission: 'club:view'
  },
  {
    path: '/manage/dict',
    title: '系统管理',
    desc: '维护系统字典类型与字典数据',
    icon: 'system',
    permission: 'rbac:manage'
  }
]

const menus = computed(() => {
  const permissions = userStore.permissions || []
  if (permissions.includes('*:*:*')) {
    return allMenus
  }
  return allMenus.filter(item => permissions.includes(item.permission))
})
</script>

<style scoped>
.welcome-card {
  margin-bottom: 20px;
  background: linear-gradient(135deg, #FFF7EA, #FFFDF9);
  border: 1px solid #F3E6D2;
  border-radius: 16px;
}
.welcome {
  display: flex;
  align-items: center;
  justify-content: space-between;
}
.welcome h2 {
  margin: 0 0 8px 0;
  color: #2E2A24;
  font-size: 20px;
  font-weight: 600;
}
.welcome p {
  margin: 0;
  color: #6E675D;
}
.quick-row {
  margin-bottom: 20px;
}
.quick-card {
  cursor: pointer;
  margin-bottom: 20px;
  border: 1px solid #F1ECE4;
  border-radius: 14px;
  box-shadow: 0 6px 20px rgba(122, 94, 45, 0.06);
  transition: transform 0.2s ease, box-shadow 0.2s ease, border-color 0.2s ease;
}
.quick-card:hover {
  transform: translateY(-2px);
  border-color: #F0DDBE;
  box-shadow: 0 12px 28px rgba(122, 94, 45, 0.12);
}
.quick-card :deep(.el-card__body) {
  display: flex;
  align-items: center;
  gap: 16px;
}
.quick-icon {
  width: 42px;
  height: 42px;
  padding: 9px;
  color: #E9A23C;
  background: #FFF4E1;
  border-radius: 12px;
  flex-shrink: 0;
}
.quick-title {
  font-size: 16px;
  font-weight: 600;
  color: #2E2A24;
  margin-bottom: 6px;
}
.quick-desc {
  color: #A39B90;
  font-size: 13px;
}
.info-card {
  border-radius: 14px;
  border-color: #F1ECE4;
  box-shadow: 0 6px 20px rgba(122, 94, 45, 0.06);
}
.info-card :deep(.el-descriptions__cell) {
  padding: 14px 32px 14px 0 !important;
  vertical-align: top;
}
.info-card :deep(.el-descriptions__label) {
  width: 92px;
  padding-right: 14px !important;
  color: #A39B90;
  font-weight: 500;
}
.info-card :deep(.el-descriptions__content) {
  color: #2E2A24;
  font-weight: 500;
}
html.dark .info-card :deep(.el-descriptions__label) {
  color: var(--el-text-color-secondary);
}
html.dark .info-card :deep(.el-descriptions__content) {
  color: var(--el-text-color-primary);
}

html.dark .welcome-card {
  background: linear-gradient(135deg, rgba(233, 162, 60, 0.12), var(--el-bg-color-overlay));
  border-color: var(--el-border-color);
}
html.dark .welcome h2 {
  color: var(--el-text-color-primary);
}
html.dark .welcome p {
  color: var(--el-text-color-secondary);
}
html.dark .quick-card {
  background: var(--el-bg-color-overlay);
  border-color: var(--el-border-color);
  box-shadow: none;
}
html.dark .quick-title {
  color: var(--el-text-color-primary);
}
html.dark .quick-desc {
  color: var(--el-text-color-secondary);
}
html.dark .info-card {
  border-color: var(--el-border-color);
  box-shadow: none;
}
</style>
