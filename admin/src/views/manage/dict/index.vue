<template>
  <div class="app-container">
    <el-form :model="queryParams" :inline="true">
      <el-form-item label="关键字">
        <el-input
          v-model="queryParams.keyword"
          placeholder="字典名称 / 编码"
          clearable
          style="width: 220px"
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="状态">
        <el-select v-model="queryParams.status" placeholder="全部" clearable style="width: 120px">
          <el-option label="启用" :value="1" />
          <el-option label="停用" :value="0" />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="Search" @click="handleQuery">搜索</el-button>
        <el-button icon="Refresh" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <div class="toolbar">
      <el-button type="primary" icon="Plus" @click="openTypeDialog()">新增字典类型</el-button>
    </div>

    <el-table v-loading="loading" :data="typeList">
      <el-table-column label="ID" prop="id" width="70" align="center" />
      <el-table-column label="字典名称" prop="name" min-width="140" show-overflow-tooltip />
      <el-table-column label="类型编码" prop="code" min-width="160" show-overflow-tooltip />
      <el-table-column label="状态" width="90" align="center">
        <template #default="scope">
          <el-tag :type="scope.row.status === 1 ? 'success' : 'info'">
            {{ scope.row.status === 1 ? '启用' : '停用' }}
          </el-tag>
        </template>
      </el-table-column>
      <el-table-column label="备注" prop="remark" min-width="180" show-overflow-tooltip />
      <el-table-column label="更新时间" width="170">
        <template #default="scope">{{ formatTime(scope.row.updateTime) }}</template>
      </el-table-column>
      <el-table-column label="操作" width="250" align="center" fixed="right">
        <template #default="scope">
          <el-button link type="primary" @click="openDataDrawer(scope.row)">字典数据</el-button>
          <el-button link type="primary" @click="openTypeDialog(scope.row)">编辑</el-button>
          <el-button link type="danger" @click="handleDeleteType(scope.row)">删除</el-button>
        </template>
      </el-table-column>
    </el-table>

    <pagination
      v-show="total > 0"
      :total="total"
      v-model:page="queryParams.currentPage"
      v-model:limit="queryParams.pageSize"
      @pagination="getTypeList"
    />

    <el-dialog v-model="typeDialog.visible" :title="typeDialog.title" width="500px">
      <el-form ref="typeFormRef" :model="typeForm" :rules="typeRules" label-width="90px">
        <el-form-item label="字典名称" prop="name">
          <el-input v-model="typeForm.name" placeholder="请输入字典名称" />
        </el-form-item>
        <el-form-item label="类型编码" prop="code">
          <el-input v-model="typeForm.code" placeholder="如 user_gender" />
        </el-form-item>
        <el-form-item label="状态">
          <el-switch v-model="typeForm.status" :active-value="1" :inactive-value="0" />
        </el-form-item>
        <el-form-item label="备注">
          <el-input v-model="typeForm.remark" type="textarea" :rows="3" />
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="typeDialog.visible = false">取消</el-button>
        <el-button type="primary" :loading="typeDialog.loading" @click="submitType">确定</el-button>
      </template>
    </el-dialog>

    <el-drawer
      v-model="dataDrawer.visible"
      :title="`字典数据 · ${dataDrawer.typeName}`"
      size="65%"
    >
      <el-form :inline="true">
        <el-form-item label="关键字">
          <el-input
            v-model="dataQuery.keyword"
            placeholder="标签 / 键值"
            clearable
            style="width: 200px"
            @keyup.enter="loadData"
          />
        </el-form-item>
        <el-form-item>
          <el-button type="primary" icon="Search" @click="handleDataQuery">搜索</el-button>
          <el-button type="primary" plain icon="Plus" @click="openDataDialog()">新增数据</el-button>
        </el-form-item>
      </el-form>

      <el-table v-loading="dataLoading" :data="dataList">
        <el-table-column label="ID" prop="id" width="70" align="center" />
        <el-table-column label="标签" prop="label" min-width="120" />
        <el-table-column label="键值" prop="dictValue" min-width="120" />
        <el-table-column label="排序" prop="sort" width="80" align="center" />
        <el-table-column label="状态" width="90" align="center">
          <template #default="scope">
            <el-tag :type="scope.row.status === 1 ? 'success' : 'info'">
              {{ scope.row.status === 1 ? '启用' : '停用' }}
            </el-tag>
          </template>
        </el-table-column>
        <el-table-column label="备注" prop="remark" min-width="150" show-overflow-tooltip />
        <el-table-column label="操作" width="150" align="center">
          <template #default="scope">
            <el-button link type="primary" @click="openDataDialog(scope.row)">编辑</el-button>
            <el-button link type="danger" @click="handleDeleteData(scope.row)">删除</el-button>
          </template>
        </el-table-column>
      </el-table>

      <pagination
        v-show="dataTotal > 0"
        :total="dataTotal"
        v-model:page="dataQuery.currentPage"
        v-model:limit="dataQuery.pageSize"
        @pagination="loadData"
      />
    </el-drawer>

    <el-dialog v-model="dataDialog.visible" :title="dataDialog.title" width="500px">
      <el-form ref="dataFormRef" :model="dataForm" :rules="dataRules" label-width="90px">
        <el-form-item label="字典标签" prop="label">
          <el-input v-model="dataForm.label" placeholder="展示文本" />
        </el-form-item>
        <el-form-item label="字典键值" prop="dictValue">
          <el-input v-model="dataForm.dictValue" placeholder="存储值" />
        </el-form-item>
        <el-form-item label="排序">
          <el-input-number v-model="dataForm.sort" :min="0" />
        </el-form-item>
        <el-form-item label="状态">
          <el-switch v-model="dataForm.status" :active-value="1" :inactive-value="0" />
        </el-form-item>
        <el-form-item label="备注">
          <el-input v-model="dataForm.remark" type="textarea" :rows="3" />
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="dataDialog.visible = false">取消</el-button>
        <el-button type="primary" :loading="dataDialog.loading" @click="submitData">确定</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup name="ManageDict">
import { ElMessage, ElMessageBox } from 'element-plus'
import {
  listDictTypes,
  createDictType,
  updateDictType,
  deleteDictType,
  listDictData,
  createDictData,
  updateDictData,
  deleteDictData
} from '@/api/manage/dict'

const loading = ref(false)
const typeList = ref([])
const total = ref(0)

const queryParams = reactive({
  keyword: '',
  status: null,
  currentPage: 1,
  pageSize: 10
})

const typeDialog = reactive({
  visible: false,
  loading: false,
  title: '新增字典类型'
})
const typeFormRef = ref()
const typeForm = reactive({
  id: null,
  name: '',
  code: '',
  status: 1,
  remark: ''
})
const typeRules = {
  name: [{ required: true, message: '请输入字典名称', trigger: 'blur' }],
  code: [{ required: true, message: '请输入类型编码', trigger: 'blur' }]
}

const dataDrawer = reactive({
  visible: false,
  typeId: null,
  typeName: ''
})
const dataLoading = ref(false)
const dataList = ref([])
const dataTotal = ref(0)
const dataQuery = reactive({
  keyword: '',
  currentPage: 1,
  pageSize: 10
})

const dataDialog = reactive({
  visible: false,
  loading: false,
  title: '新增字典数据'
})
const dataFormRef = ref()
const dataForm = reactive({
  id: null,
  dictTypeId: null,
  label: '',
  dictValue: '',
  sort: 0,
  status: 1,
  remark: ''
})
const dataRules = {
  label: [{ required: true, message: '请输入字典标签', trigger: 'blur' }],
  dictValue: [{ required: true, message: '请输入字典键值', trigger: 'blur' }]
}

function formatTime(value) {
  if (!value) return '-'
  return String(value).replace('T', ' ').split('.')[0]
}

function getTypeList() {
  loading.value = true
  listDictTypes({
    keyword: queryParams.keyword || undefined,
    status: queryParams.status === null ? undefined : queryParams.status,
    currentPage: queryParams.currentPage,
    pageSize: queryParams.pageSize
  }).then(res => {
    const page = (res.data && res.data.page) || {}
    typeList.value = page.records || []
    total.value = page.total || 0
  }).finally(() => {
    loading.value = false
  })
}

function handleQuery() {
  queryParams.currentPage = 1
  getTypeList()
}

function resetQuery() {
  queryParams.keyword = ''
  queryParams.status = null
  handleQuery()
}

function openTypeDialog(row) {
  typeDialog.title = row ? '编辑字典类型' : '新增字典类型'
  Object.assign(typeForm, {
    id: row ? row.id : null,
    name: row ? row.name : '',
    code: row ? row.code : '',
    status: row ? row.status : 1,
    remark: row ? row.remark : ''
  })
  typeDialog.visible = true
}

function submitType() {
  typeFormRef.value.validate(valid => {
    if (!valid) return
    typeDialog.loading = true
    const payload = {
      name: typeForm.name,
      code: typeForm.code,
      status: typeForm.status,
      remark: typeForm.remark
    }
    const action = typeForm.id
      ? updateDictType(typeForm.id, payload)
      : createDictType(payload)
    action.then(() => {
      ElMessage.success(typeForm.id ? '更新成功' : '创建成功')
      typeDialog.visible = false
      getTypeList()
    }).finally(() => {
      typeDialog.loading = false
    })
  })
}

function handleDeleteType(row) {
  ElMessageBox.confirm(
    `确认删除字典类型「${row.name}」吗？其下的字典数据会一并删除。`,
    '提示',
    { confirmButtonText: '确定', cancelButtonText: '取消', type: 'warning' }
  ).then(() => {
    deleteDictType(row.id).then(() => {
      ElMessage.success('删除成功')
      getTypeList()
    })
  }).catch(() => {})
}

function openDataDrawer(row) {
  dataDrawer.typeId = row.id
  dataDrawer.typeName = row.name
  dataDrawer.visible = true
  dataQuery.keyword = ''
  dataQuery.currentPage = 1
  loadData()
}

function loadData() {
  dataLoading.value = true
  listDictData({
    dictTypeId: dataDrawer.typeId,
    keyword: dataQuery.keyword || undefined,
    currentPage: dataQuery.currentPage,
    pageSize: dataQuery.pageSize
  }).then(res => {
    const page = (res.data && res.data.page) || {}
    dataList.value = page.records || []
    dataTotal.value = page.total || 0
  }).finally(() => {
    dataLoading.value = false
  })
}

function handleDataQuery() {
  dataQuery.currentPage = 1
  loadData()
}

function openDataDialog(row) {
  dataDialog.title = row ? '编辑字典数据' : '新增字典数据'
  Object.assign(dataForm, {
    id: row ? row.id : null,
    dictTypeId: dataDrawer.typeId,
    label: row ? row.label : '',
    dictValue: row ? row.dictValue : '',
    sort: row ? row.sort : 0,
    status: row ? row.status : 1,
    remark: row ? row.remark : ''
  })
  dataDialog.visible = true
}

function submitData() {
  dataFormRef.value.validate(valid => {
    if (!valid) return
    dataDialog.loading = true
    const payload = {
      dictTypeId: dataForm.dictTypeId,
      label: dataForm.label,
      dictValue: dataForm.dictValue,
      sort: dataForm.sort,
      status: dataForm.status,
      remark: dataForm.remark
    }
    const action = dataForm.id
      ? updateDictData(dataForm.id, payload)
      : createDictData(payload)
    action.then(() => {
      ElMessage.success(dataForm.id ? '更新成功' : '创建成功')
      dataDialog.visible = false
      loadData()
    }).finally(() => {
      dataDialog.loading = false
    })
  })
}

function handleDeleteData(row) {
  ElMessageBox.confirm(`确认删除字典数据「${row.label}」吗？`, '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(() => {
    deleteDictData(row.id).then(() => {
      ElMessage.success('删除成功')
      loadData()
    })
  }).catch(() => {})
}

onMounted(getTypeList)
</script>

<style scoped>
.toolbar {
  margin-bottom: 12px;
}
</style>
