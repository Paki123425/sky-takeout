# 苍穹外卖 - 部署指南

## 📋 目录

1. [环境准备](#环境准备)
2. [数据库部署](#数据库部署)
3. [后端部署](#后端部署)
4. [前端部署](#前端部署)
5. [Nginx 部署](#nginx-部署)
6. [生产环境配置](#生产环境配置)
7. [常见问题](#常见问题)

---

## 环境准备

### 服务器要求

| 组件 | 最低配置 | 推荐配置 |
|------|---------|---------|
| CPU | 2核 | 4核+ |
| 内存 | 4GB | 8GB+ |
| 硬盘 | 50GB | 100GB+ |
| 操作系统 | Linux (CentOS 7+/Ubuntu 18.04+) | - |

### 软件安装

#### 1. 安装 JDK 1.8

```bash
# CentOS
yum install java-1.8.0-openjdk-devel

# Ubuntu
apt-get install openjdk-8-jdk

# 验证安装
java -version
```

#### 2. 安装 MySQL 5.7+

```bash
# CentOS
yum install mysql-server

# Ubuntu
apt-get install mysql-server

# 启动 MySQL
systemctl start mysqld
systemctl enable mysqld

# 安全配置
mysql_secure_installation
```

#### 3. 安装 Redis

```bash
# CentOS
yum install redis

# Ubuntu
apt-get install redis-server

# 启动 Redis
systemctl start redis
systemctl enable redis
```

#### 4. 安装 Nginx

```bash
# CentOS
yum install nginx

# Ubuntu
apt-get install nginx

# 启动 Nginx
systemctl start nginx
systemctl enable nginx
```

#### 5. 安装 Node.js（仅开发环境）

```bash
# 使用 nvm 安装
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash

nvm install 14
nvm use 14
```

---

## 数据库部署

### 1. 创建数据库

```sql
CREATE DATABASE sky_take_out 
CHARACTER SET utf8mb4 
COLLATE utf8mb4_unicode_ci;
```

### 2. 导入数据

```bash
# 方法一：命令行导入
mysql -u root -p sky_take_out < env/sql/sky.sql

# 方法二：MySQL 客户端
mysql -u root -p
USE sky_take_out;
SOURCE /path/to/sky.sql;
```

### 3. 创建专用数据库用户（推荐）

```sql
-- 创建用户
CREATE USER 'sky_user'@'localhost' IDENTIFIED BY 'your_strong_password';

-- 授权
GRANT ALL PRIVILEGES ON sky_take_out.* TO 'sky_user'@'localhost';

-- 刷新权限
FLUSH PRIVILEGES;
```

### 4. 数据库优化配置

编辑 `/etc/my.cnf`：

```ini
[mysqld]
# 字符集
character-set-server=utf8mb4
collation-server=utf8mb4_unicode_ci

# 连接数
max_connections=200

# 缓存
innodb_buffer_pool_size=1G
query_cache_size=64M

# 日志
slow_query_log=1
slow_query_log_file=/var/log/mysql/slow.log
long_query_time=2
```

重启 MySQL：
```bash
systemctl restart mysqld
```

---

## 后端部署

### 1. 修改生产环境配置

创建 `backend/sky-server/src/main/resources/application-prod.yml`：

```yaml
server:
  port: 8080

spring:
  datasource:
    druid:
      driver-class-name: com.mysql.cj.jdbc.Driver
      url: jdbc:mysql://localhost:3306/sky_take_out?serverTimezone=Asia/Shanghai&useUnicode=true&characterEncoding=utf-8&zeroDateTimeBehavior=convertToNull&useSSL=false&allowPublicKeyRetrieval=true
      username: sky_user
      password: your_strong_password
  
  redis:
    host: localhost
    port: 6379
    password: your_redis_password
    database: 10

sky:
  jwt:
    admin-secret-key: your_production_secret_key_change_this
    admin-ttl: 720000000
    admin-token-name: token
    user-secret-key: your_production_user_secret_key_change_this
    user-ttl: 720000000
    user-token-name: authentication
  
  alioss:
    endpoint: oss-cn-shenzhen.aliyuncs.com
    access-key-id: YOUR_ACCESS_KEY_ID
    access-key-secret: YOUR_ACCESS_KEY_SECRET
    bucket-name: your-bucket-name
  
  wechat:
    appid: YOUR_WECHAT_APPID
    secret: YOUR_WECHAT_SECRET
```

### 2. Maven 打包

```bash
cd backend

# 清理并打包
mvn clean package -DskipTests

# 生成的 jar 包位置
# backend/sky-server/target/sky-server-1.0-SNAPSHOT.jar
```

### 3. 上传到服务器

```bash
# 使用 scp 上传
scp backend/sky-server/target/sky-server-1.0-SNAPSHOT.jar user@server:/opt/sky-take-out/

# 或使用 FTP/SFTP 工具
```

### 4. 创建启动脚本

创建 `/opt/sky-take-out/start.sh`：

```bash
#!/bin/bash

APP_NAME=sky-server-1.0-SNAPSHOT.jar
APP_DIR=/opt/sky-take-out

cd $APP_DIR

# 检查是否已运行
PID=$(ps -ef | grep $APP_NAME | grep -v grep | awk '{print $2}')
if [ -n "$PID" ]; then
    echo "应用已在运行，PID: $PID"
    exit 1
fi

# 启动应用
export SKY_AI_API_KEY=${SKY_AI_API_KEY:-"your-bailian-api-key"}

nohup java -jar \
  -Xms512m \
  -Xmx1024m \
  -XX:+UseG1GC \
  -XX:MaxGCPauseMillis=200 \
  -Dspring.profiles.active=prod \
  $APP_NAME > app.log 2>&1 &

echo "应用启动中..."
sleep 3

# 检查启动状态
PID=$(ps -ef | grep $APP_NAME | grep -v grep | awk '{print $2}')
if [ -n "$PID" ]; then
    echo "应用启动成功，PID: $PID"
    echo "日志文件: $APP_DIR/app.log"
else
    echo "应用启动失败，请查看日志"
    tail -n 50 app.log
fi
```

创建停止脚本 `/opt/sky-take-out/stop.sh`：

```bash
#!/bin/bash

APP_NAME=sky-server-1.0-SNAPSHOT.jar

PID=$(ps -ef | grep $APP_NAME | grep -v grep | awk '{print $2}')

if [ -z "$PID" ]; then
    echo "应用未运行"
    exit 0
fi

echo "停止应用，PID: $PID"
kill -15 $PID

# 等待进程结束
for i in {1..30}; do
    PID=$(ps -ef | grep $APP_NAME | grep -v grep | awk '{print $2}')
    if [ -z "$PID" ]; then
        echo "应用已停止"
        exit 0
    fi
    sleep 1
done

# 强制终止
echo "强制终止应用"
kill -9 $PID
echo "应用已强制停止"
```

赋予执行权限：

```bash
chmod +x /opt/sky-take-out/start.sh
chmod +x /opt/sky-take-out/stop.sh
```

### 5. 启动应用

```bash
cd /opt/sky-take-out
./start.sh
```

### 6. 查看日志

```bash
# 实时查看日志
tail -f /opt/sky-take-out/app.log

# 查看错误日志
grep ERROR /opt/sky-take-out/app.log | tail -n 50
```

### 7. 配置 systemd 服务（推荐）

创建 `/etc/systemd/system/sky-take-out.service`：

```ini
[Unit]
Description=Sky Take Out Application
After=syslog.target network.target

[Service]
Type=simple
User=root
WorkingDirectory=/opt/sky-take-out
Environment="SKY_AI_API_KEY=your-bailian-api-key"
ExecStart=/usr/bin/java -jar -Xms512m -Xmx1024m -Dspring.profiles.active=prod sky-server-1.0-SNAPSHOT.jar
ExecStop=/bin/kill -15 $MAINPID
Restart=always
RestartSec=10

[Install]
WantedBy=multi-user.target
```

启动服务：

```bash
systemctl daemon-reload
systemctl start sky-take-out
systemctl enable sky-take-out
systemctl status sky-take-out
```

---

## 前端部署

### 1. 构建前端项目

```bash
cd frontend/sky-admin-web

# 安装依赖
npm install

# 构建生产版本
npm run build
```

构建完成后，会在 `dist/` 目录生成静态文件。

### 2. 上传到服务器

```bash
# 压缩文件
tar -czf sky-admin-web.tar.gz dist/

# 上传到服务器
scp sky-admin-web.tar.gz user@server:/opt/sky-take-out/

# 在服务器上解压
cd /opt/sky-take-out
tar -xzf sky-admin-web.tar.gz
```

### 3. 配置 Nginx

将前端文件放到 Nginx 目录：

```bash
# 创建目录
mkdir -p /usr/share/nginx/html/sky

# 复制文件
cp -r dist/* /usr/share/nginx/html/sky/
```

---

## Nginx 部署

### 1. 配置 Nginx

编辑 `/etc/nginx/nginx.conf` 或创建 `/etc/nginx/conf.d/sky-take-out.conf`：

```nginx
map $http_upgrade $connection_upgrade {
    default upgrade;
    '' close;
}

upstream backend_servers {
    server 127.0.0.1:8080 weight=90;
}

server {
    listen 80;
    server_name your-domain.com;  # 修改为你的域名
    
    # 前端静态资源
    location / {
        root /usr/share/nginx/html/sky;
        index index.html index.htm;
        try_files $uri $uri/ /index.html;
    }
    
    # 管理端 API
    location /api/ {
        proxy_pass http://backend_servers/admin/;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
    
    # 用户端 API
    location /user/ {
        proxy_pass http://backend_servers/user/;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    }
    
    # WebSocket
    location /ws/ {
        proxy_pass http://backend_servers/ws/;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection $connection_upgrade;
        proxy_read_timeout 3600s;
    }
    
    # 错误页面
    error_page 500 502 503 504 /50x.html;
    location = /50x.html {
        root /usr/share/nginx/html;
    }
}
```

### 2. 测试配置

```bash
nginx -t
```

### 3. 重载 Nginx

```bash
systemctl reload nginx
```

### 4. 配置 HTTPS（推荐）

使用 Let's Encrypt 免费证书：

```bash
# 安装 certbot
yum install certbot python3-certbot-nginx

# 获取证书
certbot --nginx -d your-domain.com

# 自动续期
crontab -e
# 添加：0 0 1 * * certbot renew --quiet
```

---

## 生产环境配置

### 1. 防火墙配置

```bash
# 开放必要端口
firewall-cmd --permanent --add-port=80/tcp
firewall-cmd --permanent --add-port=443/tcp
firewall-cmd --reload

# 或使用 iptables
iptables -A INPUT -p tcp --dport 80 -j ACCEPT
iptables -A INPUT -p tcp --dport 443 -j ACCEPT
```

### 2. 性能优化

#### JVM 参数优化

```bash
java -jar \
  -Xms2g \
  -Xmx4g \
  -XX:+UseG1GC \
  -XX:MaxGCPauseMillis=200 \
  -XX:+HeapDumpOnOutOfMemoryError \
  -XX:HeapDumpPath=/opt/sky-take-out/heapdump.hprof \
  sky-server-1.0-SNAPSHOT.jar
```

#### Nginx 优化

```nginx
worker_processes auto;
worker_rlimit_nofile 65535;

events {
    worker_connections 65535;
    use epoll;
}

http {
    # 开启 gzip
    gzip on;
    gzip_types text/plain text/css application/json application/javascript;
    gzip_min_length 1024;
    
    # 缓存配置
    open_file_cache max=65535 inactive=20s;
    open_file_cache_valid 30s;
}
```

### 3. 日志管理

创建日志清理脚本 `/opt/sky-take-out/clean_logs.sh`：

```bash
#!/bin/bash

LOG_DIR=/opt/sky-take-out
KEEP_DAYS=30

# 清理应用日志
find $LOG_DIR -name "*.log" -mtime +$KEEP_DAYS -delete

# 清理 Nginx 日志
find /var/log/nginx -name "*.log" -mtime +$KEEP_DAYS -delete

echo "日志清理完成"
```

设置定时任务：

```bash
crontab -e
# 每天凌晨2点清理日志
0 2 * * * /opt/sky-take-out/clean_logs.sh
```

### 4. 备份策略

创建数据库备份脚本 `/opt/sky-take-out/backup_db.sh`：

```bash
#!/bin/bash

BACKUP_DIR=/opt/backups/mysql
DATE=$(date +%Y%m%d_%H%M%S)
DB_NAME=sky_take_out
DB_USER=sky_user
DB_PASS=your_password

mkdir -p $BACKUP_DIR

mysqldump -u $DB_USER -p$DB_PASS \
  --single-transaction \
  --routines \
  --triggers \
  $DB_NAME | gzip > $BACKUP_DIR/${DB_NAME}_${DATE}.sql.gz

# 保留最近30天的备份
find $BACKUP_DIR -name "*.sql.gz" -mtime +30 -delete

echo "数据库备份完成: ${DB_NAME}_${DATE}.sql.gz"
```

设置定时任务：

```bash
crontab -e
# 每天凌晨3点备份数据库
0 3 * * * /opt/sky-take-out/backup_db.sh
```

---

## 常见问题

### Q1: 应用启动失败

**排查步骤**：
```bash
# 1. 查看日志
tail -f /opt/sky-take-out/app.log

# 2. 检查端口占用
netstat -nltp | grep 8080

# 3. 检查 Java 版本
java -version

# 4. 检查配置文件
cat /opt/sky-take-out/application-prod.yml
```

### Q2: 数据库连接失败

**检查项**：
```bash
# 1. MySQL 是否运行
systemctl status mysqld

# 2. 测试连接
mysql -h localhost -u sky_user -p sky_take_out

# 3. 检查防火墙
firewall-cmd --list-ports
```

### Q3: Redis 连接失败

**检查项**：
```bash
# 1. Redis 是否运行
systemctl status redis

# 2. 测试连接
redis-cli ping

# 3. 检查密码配置
redis-cli
AUTH your_password
```

### Q4: Nginx 502 Bad Gateway

**原因**：后端服务未启动或端口不对

**解决**：
```bash
# 1. 检查后端服务
systemctl status sky-take-out

# 2. 检查 Nginx 配置
nginx -t

# 3. 重启服务
systemctl restart sky-take-out
systemctl reload nginx
```

### Q5: 前端页面空白

**检查项**：
1. 浏览器控制台是否有错误
2. API 地址配置是否正确
3. Nginx 静态资源配置是否正确
4. 文件权限是否正确

---

## 监控与维护

### 1. 应用监控

使用 Spring Boot Actuator：

```xml
<!-- pom.xml -->
<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-actuator</artifactId>
</dependency>
```

访问：http://your-domain.com/actuator/health

### 2. 日志分析

```bash
# 查看错误数量
grep -c "ERROR" /opt/sky-take-out/app.log

# 查看慢查询
grep "slow" /var/log/mysql/slow.log | tail -n 20
```

### 3. 性能监控

```bash
# 查看系统负载
top

# 查看内存使用
free -h

# 查看磁盘使用
df -h

# 查看网络连接
netstat -an | grep ESTABLISHED | wc -l
```

---

## 安全建议

1. **修改默认密码**：数据库、Redis、JWT 密钥
2. **启用 HTTPS**：使用 SSL 证书加密传输
3. **配置防火墙**：只开放必要端口
4. **定期更新**：及时更新系统和依赖包
5. **备份数据**：定期备份数据库和文件
6. **日志审计**：定期检查日志发现异常
7. **限制访问**：使用 IP 白名单限制管理后台访问

---

## 联系支持

如遇到部署问题，请提供：
1. 错误日志
2. 系统环境信息
3. 配置文件（脱敏）

---

**祝部署顺利！** 🚀
