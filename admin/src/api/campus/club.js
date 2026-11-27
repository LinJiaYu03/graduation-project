import request from '@/utils/request'

// 社团分页列表
export function searchClubs(data) {
  return request({
    url: '/clubs/search',
    method: 'post',
    data
  })
}

// 社团成员
export function getClubMembers(clubId) {
  return request({
    url: '/clubs/' + clubId + '/members',
    method: 'get'
  })
}

// 待审核加入申请
export function getClubApplications(clubId) {
  return request({
    url: '/clubs/' + clubId + '/applications',
    method: 'get'
  })
}

// 审核加入申请
export function auditClubMember(clubId, userId, approved) {
  return request({
    url: '/clubs/' + clubId + '/members/' + userId + '/audit',
    method: 'post',
    data: { approved }
  })
}

// 设置/取消社团管理员
export function setClubManager(clubId, userId, isManager) {
  return request({
    url: '/clubs/' + clubId + '/members/' + userId + '/manager',
    method: 'post',
    params: { isManager }
  })
}
