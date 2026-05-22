import request from '@/utils/request'

/**
 * 获取店铺营业状态
 */
export const getShopStatus = () => {
  return request({
    url: '/shop/status',
    method: 'get'
  })
}

/**
 * 设置店铺营业状态
 * @param status 1:营业中 0:打烊中
 */
export const setShopStatus = (status: number) => {
  return request({
    url: `/shop/${status}`,
    method: 'put'
  })
}
