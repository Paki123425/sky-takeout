# 苍穹外卖 - 文档中心

## 📚 文档目录

欢迎来到苍穹外卖项目文档中心！这里包含了项目的所有技术文档。

---

## 📖 核心文档

### 1. [项目说明 (README.md)](./README.md)
**适合人群**：所有人

**内容概览**：
- ✅ 项目简介与技术栈
- ✅ 项目结构说明
- ✅ 快速开始指南
- ✅ 功能模块介绍
- ✅ 常见问题解答

**推荐阅读顺序**：⭐ 第一个阅读

---

### 2. [数据库说明 (DATABASE.md)](./DATABASE.md)
**适合人群**：开发人员、DBA

**内容概览**：
- ✅ 11 张数据表详细说明
- ✅ 字段定义与类型
- ✅ 表关系图
- ✅ 常用 SQL 查询示例
- ✅ 性能优化建议

**使用场景**：
- 了解数据结构
- 编写 SQL 查询
- 数据库优化

---

### 3. [API 接口文档 (API.md)](./API.md)
**适合人群**：前端开发、后端开发、测试人员

**内容概览**：
- ✅ 认证机制说明
- ✅ 所有 API 接口列表
- ✅ 请求参数与响应格式
- ✅ WebSocket 实时消息
- ✅ 状态码说明

**使用场景**：
- 前端对接接口
- 接口测试
- 了解业务逻辑

**在线文档**：http://localhost:8080/doc.html（推荐）

---

### 4. [部署指南 (DEPLOYMENT.md)](./DEPLOYMENT.md)
**适合人群**：运维人员、后端开发

**内容概览**：
- ✅ 环境准备与软件安装
- ✅ 数据库部署
- ✅ 后端服务部署
- ✅ 前端项目部署
- ✅ Nginx 配置与 HTTPS
- ✅ 生产环境优化
- ✅ 备份与监控

**使用场景**：
- 服务器部署
- 生产环境配置
- 性能调优

---

### 5. [Nginx 配置指南 (NGINX.md)](./NGINX.md)
**适合人群**：运维人员、全栈开发

**内容概览**：
- ✅ Nginx 快速启动
- ✅ 配置文件详解
- ✅ 反向代理配置
- ✅ WebSocket 支持
- ✅ 性能优化
- ✅ 常见问题

**使用场景**：
- Nginx 配置
- 静态资源部署
- 负载均衡

---

## 🎯 快速导航

### 我是新手，如何开始？

1. 📖 阅读 [项目说明](./README.md) 了解项目
2. 🗄️ 查看 [数据库说明](./DATABASE.md) 理解数据结构
3. 🚀 按照 [部署指南](./DEPLOYMENT.md) 搭建环境
4. 🔧 参考 [API 文档](./API.md) 进行开发

### 我要部署到服务器

1. 📦 阅读 [部署指南](./DEPLOYMENT.md)
2. ⚙️ 配置 [Nginx](./NGINX.md)
3. 🗄️ 导入 [数据库](./DATABASE.md)
4. 🔒 检查安全配置

### 我要开发新功能

1. 📊 查看 [数据库结构](./DATABASE.md)
2. 🔌 参考 [API 文档](./API.md)
3. 📝 了解代码规范
4. 🧪 编写测试用例

### 我遇到了问题

1. ❓ 查看 [README - 常见问题](./README.md#常见问题)
2. 🔍 查看 [部署指南 - 常见问题](./DEPLOYMENT.md#常见问题)
3. 🌐 查看 [Nginx - 常见问题](./NGINX.md#常见问题)
4. 📋 查看日志文件

---

## 📂 项目结构

```
sky-take-out/
├── backend/                    # 后端项目
│   ├── sky-common/            # 公共模块
│   ├── sky-pojo/              # 实体类
│   └── sky-server/            # 核心业务
│
├── frontend/                   # 前端项目
│   ├── sky-admin-web/         # 管理后台
│   └── mp-weixin/             # 微信小程序
│
├── env/                        # 开发环境
│   ├── nginx-1.20.2/          # Nginx
│   └── sql/                   # 数据库脚本
│
└── docs/                       # 📚 文档（你在这里）
    ├── INDEX.md               # 文档索引（本文件）
    ├── README.md              # 项目说明
    ├── DATABASE.md            # 数据库说明
    ├── API.md                 # API 文档
    ├── DEPLOYMENT.md          # 部署指南
    └── NGINX.md               # Nginx 配置
```

---

## 🔗 外部资源

### 技术文档
- [Spring Boot 官方文档](https://spring.io/projects/spring-boot)
- [Vue.js 官方文档](https://cn.vuejs.org/)
- [Element UI 文档](https://element.eleme.cn/)
- [MyBatis 文档](https://mybatis.org/mybatis-3/zh/index.html)
- [Nginx 中文文档](http://www.nginx.cn/doc/)

### 工具下载
- [JDK 1.8](https://www.oracle.com/java/technologies/javase/javase8-archive-downloads.html)
- [Maven](https://maven.apache.org/download.cgi)
- [MySQL](https://dev.mysql.com/downloads/mysql/)
- [Redis](https://redis.io/download)
- [Node.js](https://nodejs.org/)
- [微信开发者工具](https://developers.weixin.qq.com/miniprogram/dev/devtools/download.html)

---

## 📞 获取帮助

### 遇到问题？

1. **查看文档**：大部分问题都能在文档中找到答案
2. **查看日志**：
   - 后端日志：`backend/sky-server/logs/`
   - Nginx 日志：`env/nginx-1.20.2/logs/`
   - 浏览器控制台：F12 开发者工具
3. **搜索问题**：使用搜索引擎查找解决方案
4. **联系团队**：向项目组寻求帮助

### 提交反馈

如果发现文档错误或需要补充，请：
1. 记录问题详情
2. 提供复现步骤
3. 截图或日志
4. 联系文档维护者

---

## 📝 文档更新记录

| 日期 | 版本 | 更新内容 | 作者 |
|------|------|---------|------|
| 2026-05-22 | 1.0 | 初始版本，创建所有核心文档 | AI Assistant |
| 2026-06-01 | 1.1 | 新增 AI 智能聊天助手模块（API/DB/部署） | AI Assistant |

---

## ✨ 使用提示

### 阅读技巧
- 📌 使用浏览器的搜索功能（Ctrl+F）快速定位
- 🔖 收藏常用文档页面
- 📱 文档支持 Markdown 格式，可在任何 Markdown 阅读器中查看

### 文档格式
所有文档均使用 Markdown 格式编写，推荐使用以下工具查看：
- VS Code + Markdown 插件
- Typora
- Markdown Pad
- 在线预览：GitHub/Gitee

---

## 🎉 开始使用

选择适合你的文档开始阅读吧！

**推荐阅读路径**：
```
新手入门：README → DATABASE → API → DEPLOYMENT
部署上线：DEPLOYMENT → NGINX → DATABASE
功能开发：API → DATABASE → README
问题排查：README (FAQ) → 对应文档 (FAQ) → 日志
```

---

**祝使用愉快！** 🚀

*最后更新：2026-05-22*
