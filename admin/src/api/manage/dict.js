import request from '@/utils/request'

export function listDictTypes(params) {
  return request({
    url: '/dicts/types',
    method: 'get',
    params
  })
}

export function listDictTypeOptions() {
  return request({
    url: '/dicts/types/options',
    method: 'get'
  })
}

export function createDictType(data) {
  return request({
    url: '/dicts/types',
    method: 'post',
    data
  })
}

export function updateDictType(dictTypeId, data) {
  return request({
    url: '/dicts/types/' + dictTypeId,
    method: 'put',
    data
  })
}

export function deleteDictType(dictTypeId) {
  return request({
    url: '/dicts/types/' + dictTypeId,
    method: 'delete'
  })
}

export function listDictData(params) {
  return request({
    url: '/dicts/data',
    method: 'get',
    params
  })
}

export function createDictData(data) {
  return request({
    url: '/dicts/data',
    method: 'post',
    data
  })
}

export function updateDictData(dictDataId, data) {
  return request({
    url: '/dicts/data/' + dictDataId,
    method: 'put',
    data
  })
}

export function deleteDictData(dictDataId) {
  return request({
    url: '/dicts/data/' + dictDataId,
    method: 'delete'
  })
}
