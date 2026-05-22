# Nginx 配置与使用指南

## 📖 概述

本项目使用 Nginx 1.20.2 作为 Web 服务器和反向代理服务器。

---

## 🚀 快速启动

### Windows 系统

```powershell
# 进入 Nginx 目录
cd env\nginx-1.20.2

# 启动 Nginx
start nginx.exe

# 验证是否启动成功
tasklist | findstr nginx

# 访问测试
# 浏览器打开: http://localhost
```

### 常用命令

```powershell
# 重新加载配置（不中断服务）
nginx.exe -s reload

# 停止 Nginx
nginx.exe -s stop

# 快速停止
nginx.exe -s quit

# 检查配置文件语法
nginx.exe -t
```

---

## ⚙️ 配置说明

### 配置文件位置
```
env/nginx-1.20.2/conf/nginx.conf
```

### 核心配置解析

#### 1. WebSocket 支持
```nginx
map $http_upgrade $connection_upgrade{
    default upgrade;
    '' close;
}
```
用于处理 WebSocket 连接的升级。

#### 2. 后端服务器
```nginx
upstream webservers{
    server 127.0.0.1:8080 weight=90;
}
```
定义后端 Spring Boot 应用服务器，支持负载均衡。

#### 3. 前端静态资源
```nginx
location / {
    root   html/sky;
    index  index.html index.htm;
    try_files $uri $uri/ /index.html;
}
```
- `root`: 前端文件存放目录
- `try_files`: 支持 Vue Router 的 history 模式

#### 4. API 反向代理
```nginx
# 管理端 API
location /api/ {
    proxy_pass http://localhost:8080/admin/;
    proxy_set_header Host $host;
    proxy_set_header X-Real-IP $remote_addr;
    proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    proxy_set_header X-Forwarded-Proto $scheme;
}

# 用户端 API
location /user/ {
    proxy_pass http://webservers/user/;
    proxy_set_header Host $host;
    proxy_set_header X-Real-IP $remote_addr;
    proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
}
```
将前端请求转发到后端服务。

#### 5. WebSocket 代理
```nginx
location /ws/ {
    proxy_pass http://webservers/ws/;
    proxy_http_version 1.1;
    proxy_read_timeout 3600s;
    proxy_set_header Upgrade $http_upgrade;
    proxy_set_header Connection "$connection_upgrade";
}
```
支持实时消息推送（新订单提醒、催单等）。

---

## 📁 部署前端文件

### 1. 构建前端项目
```bash
cd frontend/sky-admin-web
npm run build
```

### 2. 复制文件到 Nginx
```bash
# 创建目录
mkdir env\nginx-1.20.2\html\sky

# 复制构建文件
cp -r frontend/sky-admin-web/dist/* env/nginx-1.20.2/html/sky/
```

### 3. 重启 Nginx
```powershell
cd env\nginx-1.20.2
nginx.exe -s reload
```

---

## 🔧 常见配置修改

### 修改监听端口

编辑 `nginx.conf`：
```nginx
server {
    listen 80;  # 修改为你想要的端口
    server_name localhost;
    ...
}
```

### 修改后端地址

如果后端不在 8080 端口：
```nginx
location /api/ {
    proxy_pass http://localhost:你的端口/admin/;
}
```

### 启用 Gzip 压缩

取消注释并修改：
```nginx
gzip on;
gzip_types text/plain text/css application/json application/javascript;
gzip_min_length 1024;
```

### 配置域名

```nginx
server {
    listen 80;
    server_name your-domain.com www.your-domain.com;
    ...
}
```

---

## 🔍 日志查看

### 访问日志
```
env/nginx-1.20.2/logs/access.log
```

### 错误日志
```
env/nginx-1.20.2/logs/error.log
```

### 实时查看日志（PowerShell）
```powershell
Get-Content env\nginx-1.20.2\logs\error.log -Wait -Tail 50
```

---

## ⚠️ 常见问题

### Q1: Nginx 启动失败

**可能原因**：
1. 端口被占用
2. 配置文件语法错误

**解决方法**：
```powershell
# 检查端口占用
netstat -ano | findstr :80

# 检查配置文件
nginx.exe -t

# 查看错误日志
Get-Content logs\error.log -Tail 50
```

### Q2: 访问出现 404

**检查项**：
1. 前端文件是否正确放置在 `html/sky/` 目录
2. `index.html` 是否存在
3. `try_files` 配置是否正确

### Q3: API 请求失败（502 Bad Gateway）

**原因**：后端服务未启动

**解决**：
```powershell
# 检查后端服务是否运行
# 启动后端服务
cd backend\sky-server
mvn spring-boot:run
```

### Q4: WebSocket 连接失败

**检查项**：
1. WebSocket 配置是否正确
2. 后端 WebSocket 服务是否启动
3. 防火墙是否阻止连接

---

## 🔒 安全配置建议

### 1. 隐藏 Nginx 版本号

```nginx
http {
    server_tokens off;
}
```

### 2. 限制请求大小

```nginx
http {
    client_max_body_size 10M;
}
```

### 3. 添加安全头

```nginx
add_header X-Frame-Options "SAMEORIGIN";
add_header X-Content-Type-Options "nosniff";
add_header X-XSS-Protection "1; mode=block";
```

### 4. 配置 HTTPS

```nginx
server {
    listen 443 ssl;
    server_name your-domain.com;
    
    ssl_certificate cert.pem;
    ssl_certificate_key cert.key;
    ssl_protocols TLSv1.2 TLSv1.3;
    ssl_ciphers HIGH:!aNULL:!MD5;
    
    # ... 其他配置
}
```

---

## 📊 性能优化

### 1. 调整 worker 进程数

```nginx
worker_processes auto;  # 自动根据 CPU 核心数设置
```

### 2. 增加连接数

```nginx
events {
    worker_connections 2048;
}
```

### 3. 启用缓存

```nginx
http {
    # 静态文件缓存
    location ~* \.(jpg|jpeg|png|gif|ico|css|js)$ {
        expires 30d;
        add_header Cache-Control "public, immutable";
    }
}
```

### 4. 开启 Gzip

```nginx
http {
    gzip on;
    gzip_vary on;
    gzip_proxied any;
    gzip_comp_level 6;
    gzip_types text/plain text/css application/json application/javascript text/xml application/xml;
}
```

---

## 🔄 开机自启动（Windows）

### 方法一：使用任务计划程序

1. 打开"任务计划程序"
2. 创建基本任务
3. 触发器：计算机启动时
4. 操作：启动程序
   - 程序：`C:\path\to\nginx.exe`
   - 参数：无

### 方法二：使用批处理脚本

创建 `start_nginx.bat`：
```batch
@echo off
cd C:\path\to\nginx-1.20.2
start nginx.exe
```

将快捷方式放入启动文件夹：
```
shell:startup
```

---

## 📝 配置示例

### 完整的生产环境配置

```nginx
worker_processes auto;

events {
    worker_connections 2048;
}

http {
    include mime.types;
    default_type application/octet-stream;
    
    sendfile on;
    keepalive_timeout 65;
    
    # Gzip 压缩
    gzip on;
    gzip_types text/plain text/css application/json application/javascript;
    
    # WebSocket
    map $http_upgrade $connection_upgrade{
        default upgrade;
        '' close;
    }
    
    upstream backend {
        server 127.0.0.1:8080;
    }
    
    server {
        listen 80;
        server_name your-domain.com;
        
        # 前端
        location / {
            root html/sky;
            index index.html;
            try_files $uri $uri/ /index.html;
        }
        
        # API
        location /api/ {
            proxy_pass http://backend/admin/;
            proxy_set_header Host $host;
            proxy_set_header X-Real-IP $remote_addr;
        }
        
        location /user/ {
            proxy_pass http://backend/user/;
            proxy_set_header Host $host;
            proxy_set_header X-Real-IP $remote_addr;
        }
        
        # WebSocket
        location /ws/ {
            proxy_pass http://backend/ws/;
            proxy_http_version 1.1;
            proxy_set_header Upgrade $http_upgrade;
            proxy_set_header Connection $connection_upgrade;
        }
    }
}
```

---

## 🎯 最佳实践

1. **定期轮转日志**：避免日志文件过大
2. **监控 Nginx 状态**：使用 nginx stub_status 模块
3. **备份配置文件**：修改前务必备份
4. **测试配置**：每次修改后执行 `nginx -t`
5. **优雅重载**：使用 `reload` 而非 `restart`
6. **安全更新**：及时升级到最新稳定版本

---

## 📞 技术支持

- Nginx 官方文档：https://nginx.org/en/docs/
- Nginx 中文文档：http://www.nginx.cn/doc/

---

**Nginx 配置完成！** 🎉
