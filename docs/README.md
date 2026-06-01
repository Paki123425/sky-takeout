# 苍穹外卖 (Sky Take Out)

## 📖 项目简介

苍穹外卖是一个完整的外卖点餐系统，采用前后端分离架构，包含管理后台、用户小程序和管理端 API。

### 项目特点
- 🎯 **前后端分离**：Vue.js + Spring Boot
- 📱 **多端支持**：Web 管理端 + 微信小程序
- 🔐 **JWT 认证**：安全的身份验证机制
- 📊 **数据统计**：多维度数据分析与报表
- 🛒 **完整业务**：菜品管理、订单处理、支付流程
- 🤖 **AI 智能助手**：基于阿里云百炼大模型的智能点餐推荐（SSE 流式响应）

---

## 🏗️ 技术栈

### 后端技术
- **框架**：Spring Boot 2.7.3
- **持久层**：MyBatis + PageHelper
- **数据库**：MySQL 5.7+
- **缓存**：Redis
- **连接池**：Druid
- **接口文档**：Knife4j (Swagger)
- **文件存储**：阿里云 OSS
- **WebSocket**：实时消息推送
- **AI 大模型**：阿里云百炼 API（OkHttp + SSE 流式响应）
- **工具类**：Lombok, FastJSON, Apache POI

### 前端技术（管理端）
- **框架**：Vue 2.6 + TypeScript
- **UI 组件**：Element UI
- **状态管理**：Vuex
- **路由**：Vue Router
- **HTTP 客户端**：Axios
- **图表**：ECharts
- **构建工具**：Vue CLI

### 小程序端
- **框架**：Uni-app
- **UI 组件**：uni-ui

---

## 📁 项目结构

```
sky-take-out/
├── backend/                    # 后端项目
│   ├── sky-common/            # 公共模块（工具类、常量等）
│   ├── sky-pojo/              # 实体类模块（DTO、VO、Entity）
│   ├── sky-server/            # 核心业务模块
│   │   ├── src/main/java/     # Java 源码
│   │   ├── src/main/resources/# 配置文件
│   │   └── pom.xml
│   └── pom.xml                # Maven 父工程配置
│
├── frontend/                   # 前端项目
│   ├── sky-admin-web/         # 管理后台（Vue.js）
│   │   ├── src/
│   │   │   ├── api/           # API 接口
│   │   │   ├── views/         # 页面组件
│   │   │   ├── components/    # 公共组件
│   │   │   ├── router/        # 路由配置
│   │   │   ├── store/         # Vuex 状态管理
│   │   │   └── utils/         # 工具函数
│   │   ├── package.json
│   │   └── vue.config.js
│   └── mp-weixin/             # 微信小程序（Uni-app）
│
├── env/                        # 开发环境
│   ├── nginx-1.20.2/          # Nginx 服务器
│   │   └── conf/nginx.conf    # Nginx 配置
│   └── sql/                   # 数据库脚本
│       └── sky.sql            # 数据库初始化脚本
│
└── docs/                       # 项目文档
    ├── README.md              # 项目说明（本文件）
    ├── DEPLOYMENT.md          # 部署指南
    └── API.md                 # API 接口文档
```

---

## 🚀 快速开始

### 前置要求

确保已安装以下软件：

| 软件 | 版本要求 | 说明 |
|------|---------|------|
| JDK | 1.8+ | Java 开发环境 |
| Maven | 3.6+ | 项目构建工具 |
| MySQL | 5.7+ | 关系型数据库 |
| Redis | 5.0+ | 缓存数据库 |
| Node.js | 14-16 | 前端运行环境（推荐 14.x） |
| 微信开发者工具 | 最新版 | 小程序开发（可选） |

### 1️⃣ 数据库准备

```bash
# 1. 创建数据库
mysql -u root -p -e "CREATE DATABASE sky_take_out CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"

# 2. 导入 SQL 脚本
mysql -u root -p sky_take_out < env/sql/sky.sql
```

### 2️⃣ 配置后端

修改 `backend/sky-server/src/main/resources/application-dev.yml`：

```yaml
sky:
  datasource:
    host: localhost        # MySQL 地址
    port: 3306            # MySQL 端口
    database: sky_take_out # 数据库名
    username: root        # MySQL 用户名
    password: your_password # MySQL 密码
  
  redis:
    host: localhost       # Redis 地址
    port: 6379           # Redis 端口
    password: your_redis_password # Redis 密码（如无密码则留空）
    database: 10         # Redis 数据库编号
```

### 3️⃣ 启动后端服务

```bash
# 进入后端目录
cd backend

# Maven 编译打包
mvn clean install -DskipTests

# 启动服务
cd sky-server
mvn spring-boot:run
```

后端服务将在 **http://localhost:8080** 启动

**访问接口文档**：http://localhost:8080/doc.html

### 4️⃣ 启动前端管理端

```bash
# 进入前端目录
cd frontend/sky-admin-web

# 安装依赖（首次运行）
npm install

# 启动开发服务器
# Windows PowerShell
$env:NODE_OPTIONS="--openssl-legacy-provider"
npm run serve

# 或使用 CMD
set NODE_OPTIONS=--openssl-legacy-provider && npm run serve
```

前端管理端将在 **http://localhost:8888** 启动

**默认登录账号**：
- 用户名：`admin`
- 密码：`123456`

### 5️⃣ 启动 Nginx（生产环境）

```bash
# 进入 Nginx 目录
cd env/nginx-1.20.2

# 启动 Nginx
start nginx.exe

# 重新加载配置
nginx.exe -s reload

# 停止 Nginx
nginx.exe -s stop
```

Nginx 将在 **http://localhost:80** 启动

---

## 📋 功能模块

### 管理后台功能

#### 1. 工作台
- 今日数据概览
- 订单统计
- 菜品/套餐总览

#### 2. 数据统计
- 营业额统计（折线图）
- 用户统计（折线图）
- 订单统计（柱状图）
- 销量排名 TOP10（条形图）
- 数据导出（Excel）

#### 3. 订单管理
- 订单列表查询
- 订单详情查看
- 订单状态管理（接单、拒单、取消、派送、完成）
- 催单提醒

#### 4. 商品管理
- **菜品管理**：增删改查、启售/停售
- **套餐管理**：增删改查、启售/停售
- **分类管理**：菜品分类、套餐分类

#### 5. 员工管理
- 员工列表
- 添加/编辑员工
- 启用/禁用账号
- 权限管理

#### 6. 消息通知
- 新订单提醒
- 催单提醒
- 消息列表
- 标记已读

#### 7. AI 智能助手
- **用户端**：AI 智能点餐推荐（口味偏好、预算、场景）
- **管理端**：AI 运营问答（数据查询、经营建议）
- **技术特性**：SSE 流式响应、打字机效果、菜单上下文注入
- **大模型**：阿里云百炼 API 驱动

#### 8. 店铺管理
- 营业状态设置（营业中/打烊中）

---

## 🔧 配置说明

### 环境变量配置

#### 前端配置 (.env.development)

```env
# 后端 API 地址
VUE_APP_URL = 'http://localhost:8080/admin'

# WebSocket 地址
VUE_APP_SOCKET_URL = 'ws://localhost:8080/ws/'

# 删除权限控制
VUE_APP_DELETE_PERMISSIONS = true
```

#### 后端配置 (application-dev.yml)

主要配置项：
- 数据库连接（MySQL）
- Redis 连接
- 阿里云 OSS（图片上传）
- 微信小程序配置（AppID、Secret）
- JWT 密钥配置
- **阿里云百炼 API Key**（通过环境变量 `SKY_AI_API_KEY` 注入，不写入配置文件）

---

## 🌐 Nginx 配置说明

### 反向代理配置

```nginx
# 管理端 API 代理
location /api/ {
    proxy_pass http://localhost:8080/admin/;
}

# 用户端 API 代理
location /user/ {
    proxy_pass http://localhost:8080/user/;
}

# WebSocket 代理
location /ws/ {
    proxy_pass http://localhost:8080/ws/;
    proxy_http_version 1.1;
    proxy_set_header Upgrade $http_upgrade;
    proxy_set_header Connection "upgrade";
}
```

### 前端静态资源

```nginx
location / {
    root html/sky;
    index index.html index.htm;
}
```

将前端构建后的文件放入 `nginx/html/sky/` 目录

---

## 📝 开发注意事项

### 1. Node.js 版本问题

如果使用 Node.js 17+，需要设置环境变量：

```bash
# Windows PowerShell
$env:NODE_OPTIONS="--openssl-legacy-provider"

# Linux/Mac
export NODE_OPTIONS=--openssl-legacy-provider
```

或在 `package.json` 中添加：

```json
{
  "scripts": {
    "serve": "NODE_OPTIONS=--openssl-legacy-provider vue-cli-service serve"
  }
}
```

### 2. 数据库字符集

确保使用 `utf8mb4` 字符集，以支持 emoji 等特殊字符。

### 3. Redis 配置

- 如未设置密码，将 `password` 配置为空或注释掉
- 建议使用独立的 Redis 数据库编号（如 db 10）

### 4. 图片上传

项目使用阿里云 OSS 存储图片，需要在配置文件中设置：
- endpoint
- access-key-id
- access-key-secret
- bucket-name

---

## 🔍 常见问题

### Q1: 前端启动报错 "Cannot find module 'fibers'"

**解决方案**：这是 fibers 模块与 Node.js 版本不兼容导致的警告，不影响运行。可以忽略或降级 Node.js 到 14.x。

### Q2: 后端启动失败，提示数据库连接错误

**检查项**：
1. MySQL 服务是否启动
2. 数据库 `sky_take_out` 是否创建
3. 用户名密码是否正确
4. 端口号是否正确

### Q3: 登录后无法访问接口

**检查项**：
1. 后端服务是否正常运行
2. 前端配置的 API 地址是否正确
3. 浏览器控制台是否有 CORS 错误
4. JWT Token 是否正常传递

### Q4: 图片上传失败

**检查项**：
1. 阿里云 OSS 配置是否正确
2. AccessKey 是否有上传权限
3. Bucket 是否存在且可访问

---

## 📞 技术支持

如有问题，请检查：
1. 后端日志：`backend/sky-server/logs/`
2. 前端控制台：浏览器 F12 开发者工具
3. Nginx 日志：`env/nginx-1.20.2/logs/`

---

## 📄 许可证

本项目仅供学习使用。

---

## 🎉 致谢

感谢黑马程序员提供的优质课程内容！

---

**祝使用愉快！** 🚀
