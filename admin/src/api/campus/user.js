import request from '@/utils/request'

// 用户分页列表
export function listUsers(params) {
  return request({
    url: '/users',
    method: 'get',
    params
  })
}

// 删除用户
export function deleteUser(userId) {
  return request({
    url: '/users/' + userId,
    method: 'delete'
  })
}

// 角色列表
export function listRoles() {
  return request({
    url: '/rbac/roles',
    method: 'get'
  })
}

// 分配全局角色
export function assignUserRoles(userId, roleCodes) {
  return request({
    url: '/rbac/users/' + userId + '/roles',
    method: 'put',
    data: { roleCodes }
  })
}
