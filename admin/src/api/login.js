import request from '@/utils/request'
import { getRefreshToken } from '@/utils/auth'

// 登录方法（FastAPI: /api/v1/users/login）
export function login(username, password) {
  return request({
    url: '/users/login',
    headers: {
      isToken: false,
      repeatSubmit: false
    },
    method: 'post',
    data: { username, password }
  })
}

// 获取用户信息：用户资料 + 角色权限
export function getInfo() {
  return Promise.all([
    request({ url: '/users/profile', method: 'get' }),
    request({ url: '/rbac/me', method: 'get' })
  ]).then(([profileRes, rbacRes]) => {
    const profile = profileRes.data || {}
    const rbac = rbacRes.data || {}
    return {
      user: {
        userId: profile.id,
        userName: profile.username,
        nickName: profile.realName || profile.username,
        avatar: profile.avatarUrl || ''
      },
      roles: (rbac.roles || []).map(item => item.code),
      permissions: rbac.permissions || []
    }
  })
}

// 退出方法
export function logout() {
  const refreshToken = getRefreshToken()
  if (!refreshToken) {
    return Promise.resolve()
  }
  return request({
    url: '/users/logout',
    method: 'post',
    data: { refreshToken }
  })
}

// 当前后端未启用验证码
export function getCodeImg() {
  return Promise.resolve({ captchaEnabled: false })
}
