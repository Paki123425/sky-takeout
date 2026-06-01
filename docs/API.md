# 苍穹外卖 - API 接口文档

## 📖 文档说明

本文档提供苍穹外卖项目的 API 接口概览。详细的接口测试请使用 Knife4j 接口文档。

**Knife4j 文档地址**：http://localhost:8080/doc.html

---

## 🔐 认证说明

### JWT Token 认证

所有需要认证的接口都需要在请求头中携带 Token：

```
Authorization: Bearer {token}
```

或

```
token: {token}
```

### Token 获取

通过登录接口获取 Token：

**接口**：`POST /admin/employee/login`

**请求体**：
```json
{
  "username": "admin",
  "password": "123456"
}
```

**响应**：
```json
{
  "code": 1,
  "msg": null,
  "data": {
    "id": 1,
    "userName": "admin",
    "name": "管理员",
    "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
  }
}
```

---

## 📋 接口分类

### 1. 员工管理 (Employee)

#### 1.1 员工登录
- **接口**：`POST /admin/employee/login`
- **说明**：员工登录获取 Token
- **权限**：无需认证

#### 1.2 新增员工
- **接口**：`POST /admin/employee`
- **说明**：添加新员工
- **权限**：需要认证

#### 1.3 员工分页查询
- **接口**：`GET /admin/employee/page`
- **参数**：
  - `page`: 页码
  - `pageSize`: 每页数量
  - `name`: 姓名（可选）
- **权限**：需要认证

#### 1.4 启用/禁用账号
- **接口**：`POST /admin/employee/status/{status}`
- **参数**：
  - `status`: 1-启用，0-禁用
  - `id`: 员工ID（查询参数）
- **权限**：需要认证

#### 1.5 查询员工详情
- **接口**：`GET /admin/employee/{id}`
- **权限**：需要认证

#### 1.6 编辑员工信息
- **接口**：`PUT /admin/employee`
- **权限**：需要认证

#### 1.7 修改密码
- **接口**：`PUT /admin/employee/editPassword`
- **权限**：需要认证

---

### 2. 分类管理 (Category)

#### 2.1 新增分类
- **接口**：`POST /admin/category`
- **请求体**：
```json
{
  "type": 1,  // 1-菜品分类，2-套餐分类
  "name": "川菜",
  "sort": 1
}
```

#### 2.2 分类分页查询
- **接口**：`GET /admin/category/page`
- **参数**：
  - `page`: 页码
  - `pageSize`: 每页数量
  - `type`: 分类类型
  - `name`: 分类名称（可选）

#### 2.3 删除分类
- **接口**：`DELETE /admin/category`
- **参数**：`ids`（支持批量删除）

#### 2.4 修改分类
- **接口**：`PUT /admin/category`

#### 2.5 启用/禁用分类
- **接口**：`POST /admin/category/status/{status}`

#### 2.6 根据类型查询分类
- **接口**：`GET /admin/category/list`
- **参数**：`type`（1-菜品，2-套餐）

---

### 3. 菜品管理 (Dish)

#### 3.1 新增菜品
- **接口**：`POST /admin/dish`
- **请求体**：
```json
{
  "name": "宫保鸡丁",
  "categoryId": 10,
  "price": 38.00,
  "image": "图片URL",
  "description": "经典川菜",
  "status": 1,
  "flavorList": [
    {
      "name": "辣度",
      "value": "[{\"value\":\"微辣\"},{\"value\":\"中辣\"},{\"value\":\"特辣\"}]"
    }
  ]
}
```

#### 3.2 菜品分页查询
- **接口**：`GET /admin/dish/page`
- **参数**：
  - `page`: 页码
  - `pageSize`: 每页数量
  - `categoryId`: 分类ID
  - `name`: 菜品名称
  - `status`: 状态

#### 3.3 删除菜品
- **接口**：`DELETE /admin/dish`
- **参数**：`ids`（支持批量删除）

#### 3.4 修改菜品
- **接口**：`PUT /admin/dish`

#### 3.5 查询菜品详情
- **接口**：`GET /admin/dish/{id}`

#### 3.6 启用/停售菜品
- **接口**：`POST /admin/dish/status/{status}`

#### 3.7 根据分类查询菜品
- **接口**：`GET /admin/dish/list`
- **参数**：`categoryId`

---

### 4. 套餐管理 (Setmeal)

#### 4.1 新增套餐
- **接口**：`POST /admin/setmeal`
- **请求体**：
```json
{
  "name": "超值双人餐",
  "categoryId": 20,
  "price": 88.00,
  "image": "图片URL",
  "description": "适合2人用餐",
  "status": 1,
  "setmealDishes": [
    {
      "dishId": 1,
      "name": "宫保鸡丁",
      "price": 38.00,
      "copies": 1
    },
    {
      "dishId": 2,
      "name": "麻婆豆腐",
      "price": 28.00,
      "copies": 1
    }
  ]
}
```

#### 4.2 套餐分页查询
- **接口**：`GET /admin/setmeal/page`

#### 4.3 删除套餐
- **接口**：`DELETE /admin/setmeal`
- **参数**：`ids`

#### 4.4 修改套餐
- **接口**：`PUT /admin/setmeal`

#### 4.5 查询套餐详情
- **接口**：`GET /admin/setmeal/{id}`

#### 4.6 启用/停售套餐
- **接口**：`POST /admin/setmeal/status/{status}`

---

### 5. 订单管理 (Order)

#### 5.1 订单搜索
- **接口**：`GET /admin/order/conditionSearch`
- **参数**：
  - `page`: 页码
  - `pageSize`: 每页数量
  - `number`: 订单号
  - `phone`: 手机号
  - `status`: 订单状态
  - `beginTime`: 开始时间
  - `endTime`: 结束时间

#### 5.2 订单统计
- **接口**：`GET /admin/order/statistics`
- **说明**：获取各状态订单数量

#### 5.3 查询订单详情
- **接口**：`GET /admin/order/details/{id}`

#### 5.4 接单
- **接口**：`PUT /admin/order/confirm`
- **请求体**：
```json
{
  "id": 123,
  "status": 2
}
```

#### 5.5 拒单
- **接口**：`PUT /admin/order/rejection`
- **请求体**：
```json
{
  "id": 123,
  "rejectionReason": "缺货"
}
```

#### 5.6 取消订单
- **接口**：`PUT /admin/order/cancel`
- **请求体**：
```json
{
  "id": 123,
  "cancelReason": "用户要求取消"
}
```

#### 5.7 派送订单
- **接口**：`PUT /admin/order/delivery/{id}`

#### 5.8 完成订单
- **接口**：`PUT /admin/order/complete/{id}`

---

### 6. 数据统计 (Report)

#### 6.1 营业额统计
- **接口**：`GET /admin/report/turnoverStatistics`
- **参数**：
  - `begin`: 开始日期 (yyyy-MM-dd)
  - `end`: 结束日期 (yyyy-MM-dd)
- **响应**：
```json
{
  "dateList": "2024-01-01,2024-01-02,...",
  "turnoverList": "1200.50,1500.80,..."
}
```

#### 6.2 用户统计
- **接口**：`GET /admin/report/userStatistics`
- **参数**：同上

#### 6.3 订单统计
- **接口**：`GET /admin/report/ordersStatistics`
- **参数**：同上

#### 6.4 销量排名 TOP10
- **接口**：`GET /admin/report/top10`
- **参数**：同上

#### 6.5 导出运营数据
- **接口**：`GET /admin/report/export`
- **说明**：导出 Excel 报表

---

### 7. 工作台 (Workspace)

#### 7.1 今日数据
- **接口**：`GET /admin/workspace/businessData`
- **说明**：获取今日营业额、订单数等

#### 7.2 订单概览
- **接口**：`GET /admin/workspace/overviewOrders`

#### 7.3 菜品概览
- **接口**：`GET /admin/workspace/overviewDishes`

#### 7.4 套餐概览
- **接口**：`GET /admin/workspace/overviewSetmeals`

---

### 8. 店铺管理 (Shop)

#### 8.1 设置营业状态
- **接口**：`PUT /admin/shop/{status}`
- **参数**：`status`（1-营业中，0-打烊中）

#### 8.2 获取营业状态
- **接口**：`GET /admin/shop/status`

---

### 9. 通用接口 (Common)

#### 9.1 文件上传
- **接口**：`POST /admin/common/upload`
- **Content-Type**: `multipart/form-data`
- **参数**：`file`（文件）
- **响应**：返回文件 URL

---

### 10. 消息通知 (Messages)

#### 10.1 消息分页查询
- **接口**：`GET /admin/messages/page`

#### 10.2 未读消息数量
- **接口**：`GET /admin/messages/countUnread`

#### 10.3 批量标记已读
- **接口**：`PUT /admin/messages/batch`

#### 10.4 单条标记已读
- **接口**：`PUT /admin/messages/{id}`

---

### 11. 智能聊天助手 (AI Chat)

> 基于阿里云百炼大模型，提供 SSE 流式响应的智能问答能力。管理端和用户端各自独立。

#### 11.1 管理端 - 流式对话（SSE）
- **接口**：`GET /admin/chat/stream`
- **说明**：向 AI 发送消息，返回 SSE 流式响应（打字机效果）
- **认证**：需携带 Token（支持 URL 参数 `?token=xxx`，适配 EventSource）
- **参数**：
  - `message`：用户输入的消息
- **响应格式**（SSE 事件流）：
```
data: 你好
data: ！今天
data: 想吃什么
data: 呢？
...
```
- **前端示例**：
```javascript
const eventSource = new EventSource(
  `/api/chat/stream?message=${encodeURIComponent(msg)}&token=${token}`
);
eventSource.onmessage = (e) => {
  if (e.data.startsWith('[ERROR]')) {
    // 处理错误
  } else {
    // 逐字追加显示
    displayText += e.data;
  }
};
eventSource.onerror = () => eventSource.close();
```

#### 11.2 管理端 - 历史消息
- **接口**：`GET /admin/chat/history`
- **说明**：查询当前员工最近 10 条对话记录
- **响应**：
```json
{
  "code": 1,
  "data": [
    { "id": 1, "role": "user", "content": "今天订单量多少？", "createTime": "2026-06-01 10:00:00" },
    { "id": 2, "role": "assistant", "content": "今日订单共...", "createTime": "2026-06-01 10:00:05" }
  ]
}
```

#### 11.3 用户端 - 流式对话
- **接口**：`GET /user/chat/stream`
- **说明**：C 端用户通过微信小程序发起 AI 对话
- **认证**：需携带 `authentication` 请求头（也支持 URL 参数）
- **参数**：`message`（UTF-8 编码）
- **响应**：同 11.1

#### 11.4 用户端 - 历史消息
- **接口**：`GET /user/chat/history`
- **说明**：查询当前用户最近 10 条对话记录
- **响应**：同 11.2

#### AI 能力说明
- **菜品推荐**：根据口味偏好、预算、场景推荐菜品/套餐
- **菜品问答**：食材、口味、热量等咨询
- **运营问答**（管理端）：今日营业额、订单数、热销排行等

---

## 📊 订单状态说明

| 状态码 | 说明 |
|-------|------|
| 1 | 待付款 |
| 2 | 待接单 |
| 3 | 已接单 |
| 4 | 已拒单 |
| 5 | 已取消 |
| 6 | 派送中 |
| 7 | 已完成 |

---

## 🔔 WebSocket 实时消息

### 连接地址
```
ws://localhost:8080/ws/{clientId}
```

### 消息格式
```json
{
  "type": 1,  // 1-新订单，2-催单
  "content": "您有新的订单",
  "orderId": 123
}
```

### 前端示例
```javascript
const ws = new WebSocket('ws://localhost:8080/ws/' + clientId);

ws.onmessage = function(event) {
  const data = JSON.parse(event.data);
  if (data.type === 1) {
    // 处理新订单
    console.log('新订单:', data.orderId);
  } else if (data.type === 2) {
    // 处理催单
    console.log('催单:', data.content);
  }
};
```

---

## ⚠️ 响应格式说明

### 成功响应
```json
{
  "code": 1,
  "msg": null,
  "data": { ... }
}
```

### 失败响应
```json
{
  "code": 0,
  "msg": "错误信息",
  "data": null
}
```

### 分页响应
```json
{
  "code": 1,
  "msg": null,
  "data": {
    "total": 100,
    "records": [...],
    "page": 1,
    "pageSize": 10
  }
}
```

---

## 🧪 使用 Knife4j 测试

1. 访问：http://localhost:8080/doc.html
2. 选择对应的接口分组
3. 点击接口展开详情
4. 填写参数
5. 点击"发送请求"
6. 查看响应结果

---

## 📝 注意事项

1. **时间格式**：使用 `yyyy-MM-dd HH:mm:ss` 格式
2. **金额格式**：保留两位小数
3. **分页参数**：`page` 从 1 开始
4. **文件上传**：仅支持图片格式（PNG、JPEG、JPG），大小不超过 2MB
5. **字符编码**：统一使用 UTF-8

---

## 🔗 相关文档

- [项目说明](./README.md)
- [部署指南](./DEPLOYMENT.md)
- [Knife4j 在线文档](http://localhost:8080/doc.html)

---

**如有疑问，请查看详细代码实现或联系技术支持。**
