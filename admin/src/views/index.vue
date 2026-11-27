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
      <el-descriptions :column="2" border>
        <el-descriptions-item label="前端框架">Vue 3 + Element Plus</el-descriptions-item>
        <el-descriptions-item label="后端框架">FastAPI + SQLAlchemy</el-descriptions-item>
        <el-descriptions-item label="当前用户">{{ userStore.nickName }}</el-descriptions-item>
        <el-descriptions-item label="角色">
          <el-tag v-for="role in userStore.roles" :key="role" size="small" class="role-tag">
            {{ role }}
          </el-tag>
        </el-descriptions-item>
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
    path: '/campus/user',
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
}
.welcome {
  display: flex;
  align-items: center;
  justify-content: space-between;
}
.welcome h2 {
  margin: 0 0 8px 0;
}
.welcome p {
  margin: 0;
  color: #909399;
}
.quick-row {
  margin-bottom: 20px;
}
.quick-card {
  cursor: pointer;
  margin-bottom: 20px;
}
.quick-card :deep(.el-card__body) {
  display: flex;
  align-items: center;
  gap: 16px;
}
.quick-icon {
  width: 42px;
  height: 42px;
  color: #409eff;
  flex-shrink: 0;
}
.quick-title {
  font-size: 16px;
  font-weight: 600;
  margin-bottom: 6px;
}
.quick-desc {
  color: #909399;
  font-size: 13px;
}
.role-tag {
  margin-right: 6px;
}
</style>
