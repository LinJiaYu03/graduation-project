<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryRef" :inline="true">
      <el-form-item label="关键字" prop="keyword">
        <el-input
          v-model="queryParams.keyword"
          placeholder="用户名 / 姓名 / 学号"
          clearable
          style="width: 220px"
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="Search" @click="handleQuery">搜索</el-button>
        <el-button icon="Refresh" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-table v-loading="loading" :data="userList">
      <el-table-column label="ID" prop="id" width="70" align="center" />
      <el-table-column label="头像" width="80" align="center">
        <template #default="scope">
          <el-avatar :size="34" :src="scope.row.avatarUrl" />
        </template>
      </el-table-column>
      <el-table-column label="用户名" prop="username" min-width="120" show-overflow-tooltip />
      <el-table-column label="姓名" prop="realName" min-width="100" show-overflow-tooltip />
      <el-table-column label="学号" prop="studentNo" min-width="120" show-overflow-tooltip />
      <el-table-column label="性别" width="70" align="center">
        <template #default="scope">{{ genderLabel(scope.row.gender) }}</template>
      </el-table-column>
      <el-table-column label="手机号" prop="phone" min-width="130" show-overflow-tooltip />
      <el-table-column label="邮箱" prop="email" min-width="170" show-overflow-tooltip />
      <el-table-column label="角色" min-width="150">
        <template #default="scope">
          <el-tag
            v-for="role in globalRoles(scope.row)"
            :key="role.code"
            size="small"
            class="role-tag"
          >
            {{ role.name || role.code }}
          </el-tag>
          <span v-if="!globalRoles(scope.row).length">-</span>
        </template>
      </el-table-column>
      <el-table-column label="操作" width="200" align="center" fixed="right">
        <template #default="scope">
          <el-button
            link
            type="primary"
            icon="Edit"
            v-hasPermi="['user:role:assign']"
            @click="openRoleDialog(scope.row)"
          >
            分配角色
          </el-button>
          <el-button
            link
            type="danger"
            icon="Delete"
            v-hasPermi="['user:delete']"
            @click="handleDelete(scope.row)"
          >
            删除
          </el-button>
        </template>
      </el-table-column>
    </el-table>

    <pagination
      v-show="total > 0"
      :total="total"
      v-model:page="queryParams.currentPage"
      v-model:limit="queryParams.pageSize"
      @pagination="getList"
    />

    <el-dialog title="分配角色" v-model="roleDialog.visible" width="460px">
      <el-checkbox-group v-model="roleDialog.selected">
        <el-checkbox
          v-for="role in assignableRoles"
          :key="role.code"
          :label="role.code"
          class="role-checkbox"
        >
          {{ role.name }}
        </el-checkbox>
      </el-checkbox-group>
      <template #footer>
        <el-button @click="roleDialog.visible = false">取消</el-button>
        <el-button type="primary" :loading="roleDialog.loading" @click="submitRoles">确定</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup name="CampusUser">
import { ElMessage, ElMessageBox } from 'element-plus'
import { listUsers, deleteUser, listRoles, assignUserRoles } from '@/api/campus/user'

const loading = ref(false)
const userList = ref([])
const total = ref(0)
const assignableRoles = ref([])

const queryParams = reactive({
  keyword: '',
  currentPage: 1,
  pageSize: 10
})

const roleDialog = reactive({
  visible: false,
  loading: false,
  userId: null,
  selected: []
})

function getList() {
  loading.value = true
  listUsers({
    keyword: queryParams.keyword || undefined,
    currentPage: queryParams.currentPage,
    pageSize: queryParams.pageSize
  }).then(res => {
    const page = (res.data && res.data.page) || {}
    userList.value = page.records || []
    total.value = page.total || 0
  }).finally(() => {
    loading.value = false
  })
}

function genderLabel(gender) {
  if (gender === 1) return '男'
  if (gender === 0) return '女'
  return '未设置'
}

function globalRoles(row) {
  return (row.roles || []).filter(role => (role.clubId || 0) === 0)
}

function handleQuery() {
  queryParams.currentPage = 1
  getList()
}

function resetQuery() {
  queryParams.keyword = ''
  handleQuery()
}

function openRoleDialog(row) {
  roleDialog.userId = row.id
  roleDialog.selected = globalRoles(row).map(role => role.code)
  if (!assignableRoles.value.length) {
    listRoles().then(res => {
      assignableRoles.value = (res.data.items || []).filter(role => role.code !== 'CLUB_MANAGER')
    })
  }
  roleDialog.visible = true
}

function submitRoles() {
  if (!roleDialog.selected.length) {
    ElMessage.warning('至少选择一个角色')
    return
  }
  roleDialog.loading = true
  assignUserRoles(roleDialog.userId, roleDialog.selected).then(() => {
    ElMessage.success('角色分配成功')
    roleDialog.visible = false
    getList()
  }).finally(() => {
    roleDialog.loading = false
  })
}

function handleDelete(row) {
  ElMessageBox.confirm(`确认删除用户「${row.username}」吗？`, '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(() => {
    deleteUser(row.id).then(() => {
      ElMessage.success('删除成功')
      getList()
    })
  }).catch(() => {})
}

onMounted(getList)
</script>

<style scoped>
.role-tag {
  margin-right: 6px;
}
.role-checkbox {
  display: block;
  margin-bottom: 8px;
}
</style>
