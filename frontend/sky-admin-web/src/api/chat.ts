import request from '@/utils/request'

export const getChatHistory = (params: any) =>
  request({
    url: '/chat/history',
    method: 'get',
    params
  })
