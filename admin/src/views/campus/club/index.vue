<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryRef" :inline="true">
      <el-form-item label="关键字" prop="keyword">
        <el-input
          v-model="queryParams.keyword"
          placeholder="社团名称 / 简介"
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

    <el-table v-loading="loading" :data="clubList">
      <el-table-column label="ID" prop="id" width="70" align="center" />
      <el-table-column label="图标" width="80" align="center">
        <template #default="scope">
          <el-avatar :size="34" shape="square" :src="scope.row.iconUrl" />
        </template>
      </el-table-column>
      <el-table-column label="社团名称" prop="name" min-width="140" show-overflow-tooltip />
      <el-table-column label="简介" prop="description" min-width="260" show-overflow-tooltip />
      <el-table-column label="成员数" prop="memberCount" width="90" align="center" />
      <el-table-column label="状态" width="90" align="center">
        <template #default>
          <el-tag type="success">正常</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="创建时间" width="170">
        <template #default="scope">{{ formatTime(scope.row.createTime) }}</template>
      </el-table-column>
      <el-table-column label="操作" width="220" align="center" fixed="right">
        <template #default="scope">
          <el-button
            link
            type="primary"
            icon="User"
            v-hasPermi="['club:member:view']"
            @click="openMembers(scope.row)"
          >
            成员
          </el-button>
          <el-button
            link
            type="warning"
            icon="Finished"
            v-hasPermi="['club:member:audit']"
            @click="openApplications(scope.row)"
          >
            申请审核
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

    <el-drawer
      v-model="memberDrawer.visible"
      :title="`社团成员 · ${memberDrawer.clubName}`"
      size="65%"
    >
      <el-table v-loading="memberDrawer.loading" :data="memberDrawer.rows">
        <el-table-column label="用户" min-width="170">
          <template #default="scope">
            <div class="member-user">
              <el-avatar :size="30" :src="memberUser(scope.row).avatarUrl" />
              <span class="member-name">
                {{ memberUser(scope.row).realName || memberUser(scope.row).username }}
              </span>
            </div>
          </template>
        </el-table-column>
        <el-table-column label="用户名" min-width="120">
          <template #default="scope">{{ memberUser(scope.row).username || '-' }}</template>
        </el-table-column>
        <el-table-column label="学号" min-width="120">
          <template #default="scope">{{ memberUser(scope.row).studentNo || '-' }}</template>
        </el-table-column>
        <el-table-column label="身份" width="100" align="center">
          <template #default="scope">
            <el-tag v-if="scope.row.isManager" type="warning">管理员</el-tag>
            <el-tag v-else>成员</el-tag>
          </template>
        </el-table-column>
        <el-table-column label="加入时间" width="170">
          <template #default="scope">{{ formatTime(scope.row.joinTime) }}</template>
        </el-table-column>
        <el-table-column label="操作" width="150" align="center">
          <template #default="scope">
            <el-button
              v-if="!scope.row.isManager"
              link
              type="primary"
              v-hasPermi="['club:manager:assign']"
              @click="toggleManager(scope.row, true)"
            >
              设为管理员
            </el-button>
            <el-button
              v-else
              link
              type="danger"
              v-hasPermi="['club:manager:assign']"
              @click="toggleManager(scope.row, false)"
            >
              取消管理员
            </el-button>
          </template>
        </el-table-column>
      </el-table>
      <el-empty
        v-if="!memberDrawer.loading && !memberDrawer.rows.length"
        description="暂无成员"
      />
    </el-drawer>

    <el-drawer
      v-model="applicationDrawer.visible"
      :title="`加入申请 · ${applicationDrawer.clubName}`"
      size="60%"
    >
      <el-table v-loading="applicationDrawer.loading" :data="applicationDrawer.rows">
        <el-table-column label="申请用户" min-width="180">
          <template #default="scope">
            <div class="member-user">
              <el-avatar :size="30" :src="memberUser(scope.row).avatarUrl" />
              <span class="member-name">
                {{ memberUser(scope.row).realName || memberUser(scope.row).username }}
              </span>
            </div>
          </template>
        </el-table-column>
        <el-table-column label="学号" min-width="120">
          <template #default="scope">{{ memberUser(scope.row).studentNo || '-' }}</template>
        </el-table-column>
        <el-table-column label="手机号" min-width="130">
          <template #default="scope">{{ memberUser(scope.row).phone || '-' }}</template>
        </el-table-column>
        <el-table-column label="申请时间" width="170">
          <template #default="scope">{{ formatTime(scope.row.applyTime) }}</template>
        </el-table-column>
        <el-table-column label="操作" width="160" align="center">
          <template #default="scope">
            <el-button link type="success" @click="audit(scope.row, true)">通过</el-button>
            <el-button link type="danger" @click="audit(scope.row, false)">拒绝</el-button>
          </template>
        </el-table-column>
      </el-table>
      <el-empty
        v-if="!applicationDrawer.loading && !applicationDrawer.rows.length"
        description="暂无待审核申请"
      />
    </el-drawer>
  </div>
</template>

<script setup name="CampusClub">
import { ElMessage, ElMessageBox } from 'element-plus'
import {
  searchClubs,
  getClubMembers,
  getClubApplications,
  auditClubMember,
  setClubManager
} from '@/api/campus/club'

const loading = ref(false)
const clubList = ref([])
const total = ref(0)

const queryParams = reactive({
  keyword: '',
  currentPage: 1,
  pageSize: 10
})

const memberDrawer = reactive({
  visible: false,
  loading: false,
  clubId: null,
  clubName: '',
  rows: []
})

const applicationDrawer = reactive({
  visible: false,
  loading: false,
  clubId: null,
  clubName: '',
  rows: []
})

function getList() {
  loading.value = true
  searchClubs({
    keyword: queryParams.keyword || undefined,
    currentPage: queryParams.currentPage,
    pageSize: queryParams.pageSize
  }).then(res => {
    const page = (res.data && res.data.page) || {}
    clubList.value = page.records || []
    total.value = page.total || 0
  }).finally(() => {
    loading.value = false
  })
}

function handleQuery() {
  queryParams.currentPage = 1
  getList()
}

function resetQuery() {
  queryParams.keyword = ''
  handleQuery()
}

function formatTime(value) {
  if (!value) return '-'
  return String(value).replace('T', ' ').split('.')[0]
}

function memberUser(row) {
  return row.user || {}
}

function openMembers(club) {
  memberDrawer.clubId = club.id
  memberDrawer.clubName = club.name
  memberDrawer.visible = true
  loadMembers()
}

function loadMembers() {
  memberDrawer.loading = true
  getClubMembers(memberDrawer.clubId).then(res => {
    memberDrawer.rows = (res.data && res.data.items) || []
  }).finally(() => {
    memberDrawer.loading = false
  })
}

function toggleManager(row, isManager) {
  const user = memberUser(row)
  const action = isManager ? '设为管理员' : '取消管理员'
  ElMessageBox.confirm(`确认将「${user.realName || user.username}」${action}吗？`, '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(() => {
    setClubManager(memberDrawer.clubId, row.userId, isManager).then(() => {
      ElMessage.success(action + '成功')
      loadMembers()
      getList()
    })
  }).catch(() => {})
}

function openApplications(club) {
  applicationDrawer.clubId = club.id
  applicationDrawer.clubName = club.name
  applicationDrawer.visible = true
  loadApplications()
}

function loadApplications() {
  applicationDrawer.loading = true
  getClubApplications(applicationDrawer.clubId).then(res => {
    applicationDrawer.rows = (res.data && res.data.items) || []
  }).finally(() => {
    applicationDrawer.loading = false
  })
}

function audit(row, approved) {
  const user = memberUser(row)
  const action = approved ? '通过' : '拒绝'
  ElMessageBox.confirm(
    `确认${action}「${user.realName || user.username}」的加入申请吗？`,
    '提示',
    { confirmButtonText: '确定', cancelButtonText: '取消', type: 'warning' }
  ).then(() => {
    auditClubMember(applicationDrawer.clubId, row.userId, approved).then(() => {
      ElMessage.success(action + '成功')
      loadApplications()
      getList()
    })
  }).catch(() => {})
}

onMounted(getList)
</script>

<style scoped>
.member-user {
  display: flex;
  align-items: center;
  gap: 8px;
}
.member-name {
  font-weight: 500;
}
</style>
