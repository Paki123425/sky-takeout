# 苍穹外卖 - 数据库说明

## 📊 数据库概览

- **数据库名**：sky_take_out
- **字符集**：utf8mb4
- **排序规则**：utf8mb4_unicode_ci
- **表数量**：12 张

---

## 📋 数据表说明

### 1. employee（员工表）

存储管理端员工信息

| 字段 | 类型 | 说明 |
|------|------|------|
| id | bigint | 主键 |
| username | varchar | 用户名 |
| name | varchar | 姓名 |
| password | varchar | 密码（加密） |
| phone | varchar | 手机号 |
| sex | varchar | 性别 |
| id_number | varchar | 身份证号 |
| status | int | 状态（1-启用，0-禁用） |
| create_time | datetime | 创建时间 |
| update_time | datetime | 更新时间 |
| create_user | bigint | 创建人 |
| update_user | bigint | 更新人 |

---

### 2. category（分类表）

存储菜品分类和套餐分类

| 字段 | 类型 | 说明 |
|------|------|------|
| id | bigint | 主键 |
| type | int | 类型（1-菜品分类，2-套餐分类） |
| name | varchar | 分类名称 |
| sort | int | 排序 |
| status | int | 状态（1-启用，0-禁用） |
| create_time | datetime | 创建时间 |
| update_time | datetime | 更新时间 |
| create_user | bigint | 创建人 |
| update_user | bigint | 更新人 |

---

### 3. dish（菜品表）

存储菜品基本信息

| 字段 | 类型 | 说明 |
|------|------|------|
| id | bigint | 主键 |
| name | varchar | 菜品名称 |
| category_id | bigint | 分类ID |
| price | decimal | 价格 |
| image | varchar | 图片URL |
| description | varchar | 描述 |
| status | int | 状态（1-启售，0-停售） |
| create_time | datetime | 创建时间 |
| update_time | datetime | 更新时间 |
| create_user | bigint | 创建人 |
| update_user | bigint | 更新人 |

---

### 4. dish_flavor（菜品口味表）

存储菜品的口味信息（如辣度、甜度等）

| 字段 | 类型 | 说明 |
|------|------|------|
| id | bigint | 主键 |
| dish_id | bigint | 菜品ID |
| name | varchar | 口味名称 |
| value | varchar | 口味值（JSON格式） |

---

### 5. setmeal（套餐表）

存储套餐基本信息

| 字段 | 类型 | 说明 |
|------|------|------|
| id | bigint | 主键 |
| name | varchar | 套餐名称 |
| category_id | bigint | 分类ID |
| price | decimal | 价格 |
| image | varchar | 图片URL |
| description | varchar | 描述 |
| status | int | 状态（1-启售，0-停售） |
| create_time | datetime | 创建时间 |
| update_time | datetime | 更新时间 |
| create_user | bigint | 创建人 |
| update_user | bigint | 更新人 |

---

### 6. setmeal_dish（套餐菜品关系表）

存储套餐包含的菜品及份数

| 字段 | 类型 | 说明 |
|------|------|------|
| id | bigint | 主键 |
| setmeal_id | bigint | 套餐ID |
| dish_id | bigint | 菜品ID |
| name | varchar | 菜品名称 |
| price | decimal | 菜品单价 |
| copies | int | 份数 |

---

### 7. orders（订单表）

存储订单基本信息

| 字段 | 类型 | 说明 |
|------|------|------|
| id | bigint | 主键 |
| number | varchar | 订单号 |
| status | int | 订单状态 |
| user_id | bigint | 用户ID |
| address_book_id | bigint | 地址ID |
| order_time | datetime | 下单时间 |
| checkout_time | datetime | 结账时间 |
| pay_method | int | 支付方式 |
| pay_status | tinyint | 支付状态 |
| amount | decimal | 实收金额 |
| remark | varchar | 备注 |
| phone | varchar | 手机号 |
| address | varchar | 详细地址 |
| user_name | varchar | 用户名 |
| consignee | varchar | 收货人 |
| cancel_reason | varchar | 取消原因 |
| rejection_reason | varchar | 拒单原因 |
| cancel_time | datetime | 取消时间 |
| estimated_delivery_time | datetime | 预计送达时间 |
| delivery_status | tinyint | 配送状态 |
| delivery_time | datetime | 送达时间 |
| pack_amount | int | 打包费 |
| tableware_number | int | 餐具数量 |
| tableware_status | tinyint | 餐具状态 |

**订单状态说明**：
- 1：待付款
- 2：待接单
- 3：已接单
- 4：已拒单
- 5：已取消
- 6：派送中
- 7：已完成

---

### 8. order_detail（订单明细表）

存储订单中的菜品/套餐明细

| 字段 | 类型 | 说明 |
|------|------|------|
| id | bigint | 主键 |
| name | varchar | 名称 |
| image | varchar | 图片 |
| order_id | bigint | 订单ID |
| dish_id | bigint | 菜品ID |
| setmeal_id | bigint | 套餐ID |
| dish_flavor | varchar | 口味 |
| number | int | 数量 |
| amount | decimal | 金额 |

---

### 9. address_book（地址簿表）

存储用户收货地址

| 字段 | 类型 | 说明 |
|------|------|------|
| id | bigint | 主键 |
| user_id | bigint | 用户ID |
| consignee | varchar | 收货人 |
| sex | varchar | 性别 |
| phone | varchar | 手机号 |
| province_code | varchar | 省份编码 |
| province_name | varchar | 省份名称 |
| city_code | varchar | 城市编码 |
| city_name | varchar | 城市名称 |
| district_code | varchar | 区县编码 |
| district_name | varchar | 区县名称 |
| detail | varchar | 详细地址 |
| label | varchar | 标签 |
| is_default | tinyint | 是否默认（1-是，0-否） |

---

### 10. shopping_cart（购物车表）

存储用户购物车数据

| 字段 | 类型 | 说明 |
|------|------|------|
| id | bigint | 主键 |
| name | varchar | 名称 |
| image | varchar | 图片 |
| user_id | bigint | 用户ID |
| dish_id | bigint | 菜品ID |
| setmeal_id | bigint | 套餐ID |
| dish_flavor | varchar | 口味 |
| number | int | 数量 |
| amount | decimal | 金额 |
| create_time | datetime | 创建时间 |

---

### 11. user（用户表）

存储C端用户信息

| 字段 | 类型 | 说明 |
|------|------|------|
| id | bigint | 主键 |
| openid | varchar | 微信openid |
| name | varchar | 姓名 |
| phone | varchar | 手机号 |
| sex | varchar | 性别 |
| id_number | varchar | 身份证号 |
| avatar | varchar | 头像 |
| create_time | datetime | 创建时间 |

---

### 12. ai_chat_message（AI 聊天消息表）

存储 AI 智能助手对话记录

| 字段 | 类型 | 说明 |
|------|------|------|
| id | bigint | 主键 |
| user_id | bigint | C端用户ID（与 employee_id 互斥） |
| employee_id | bigint | 管理员ID（与 user_id 互斥） |
| role | varchar(16) | 角色（user / assistant） |
| content | text | 消息内容 |
| create_time | datetime | 创建时间（默认 CURRENT_TIMESTAMP） |

**索引**：
- `idx_user_id`：加速按用户查询历史
- `idx_employee_id`：加速按员工查询历史

**用途**：
- C 端用户通过微信小程序与 AI 助手对话
- 管理端员工通过后台与 AI 助手对话
- 每次对话保留最近 10 条上下文供大模型理解

---

## 🔗 表关系图

```
employee (员工)
    ↓ 创建/更新
category, dish, setmeal

category (分类)
    ↓ 关联
dish (菜品) ←→ dish_flavor (口味)
setmeal (套餐) ←→ setmeal_dish (套餐菜品)

user (用户)
    ↓ 下单
orders (订单) ←→ order_detail (订单明细)
    ↓ 使用
address_book (地址)
    ↓ 添加
shopping_cart (购物车)

user / employee
    ↓ 对话
ai_chat_message (AI 聊天记录)
```

---

## 📝 初始化数据

SQL 脚本中包含以下初始数据：

1. **员工数据**：默认管理员账号
   - 用户名：admin
   - 密码：123456（加密后存储）

2. **分类数据**：预设的菜品分类和套餐分类

3. **菜品数据**：示例菜品（川菜、粤菜等）

4. **套餐数据**：示例套餐

---

## 🔧 常用 SQL 查询

### 查询所有启用的菜品
```sql
SELECT * FROM dish WHERE status = 1;
```

### 查询某个套餐的所有菜品
```sql
SELECT sd.*, d.image 
FROM setmeal_dish sd
LEFT JOIN dish d ON sd.dish_id = d.id
WHERE sd.setmeal_id = 1;
```

### 查询今日订单
```sql
SELECT * FROM orders 
WHERE DATE(order_time) = CURDATE();
```

### 查询营业额
```sql
SELECT SUM(amount) as total_turnover
FROM orders
WHERE status = 7;  -- 已完成的订单
```

### 查询热销菜品 TOP10
```sql
SELECT od.name, SUM(od.number) as total_sales
FROM order_detail od
GROUP BY od.name
ORDER BY total_sales DESC
LIMIT 10;
```

---

## ⚠️ 注意事项

1. **字符集**：统一使用 utf8mb4，支持 emoji 等特殊字符
2. **时间字段**：使用 datetime 类型，时区为 Asia/Shanghai
3. **金额字段**：使用 decimal 类型，保留两位小数
4. **状态字段**：使用 int 或 tinyint，0/1 表示不同状态
5. **外键约束**：项目中未使用物理外键，通过代码维护关系

---

## 🔄 数据库备份

### 手动备份
```bash
mysqldump -u root -p sky_take_out > backup_$(date +%Y%m%d).sql
```

### 自动备份（Linux）
```bash
# 添加到 crontab，每天凌晨3点备份
0 3 * * * mysqldump -u root -p'password' sky_take_out | gzip > /backup/sky_$(date +\%Y\%m\%d).sql.gz
```

---

## 📊 性能优化建议

1. **索引优化**
   - orders 表的 order_time 字段建立索引
   - dish 表的 category_id 字段建立索引
   - user 表的 openid 字段建立唯一索引

2. **查询优化**
   - 避免 SELECT *，只查询需要的字段
   - 使用分页查询，避免一次性加载大量数据
   - 合理使用缓存（Redis）

3. **定期清理**
   - 清理过期的购物车数据
   - 归档历史订单数据
   - 清理无效的地址数据

---

**数据库说明文档完成！** 🎉
