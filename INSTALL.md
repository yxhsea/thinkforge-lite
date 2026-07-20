# ThinkForge Lite 安装指南

> 本文档面向第一次部署 ThinkForge Lite 的开发者，覆盖从环境准备到生产上线的完整流程。
> 预计完成时间：本地开发 **5–10 分钟**，生产部署 **20–30 分钟**。
>
> 技术栈：ThinkPHP 8 + Vue 3 + Element Plus + MySQL 8 + Vite 7

---

## 目录

1. [环境要求](#1-环境要求)
2. [获取代码](#2-获取代码)
3. [后端启动步骤](#3-后端启动步骤)
4. [前端启动步骤](#4-前端启动步骤)
5. [默认账号](#5-默认账号)
6. [生产部署注意事项](#6-生产部署注意事项)
7. [常见问题（FAQ）](#7-常见问题faq)
8. [端口规划速查表](#8-端口规划速查表)

---

## 1. 环境要求

| 组件 | 版本 | 必需 | 说明 |
|---|---|:---:|---|
| **PHP** | 8.0+（推荐 8.1+） | ✅ | 必须启用扩展：`pdo_mysql`、`mbstring`、`json`、`fileinfo` |
| **MySQL** | 8.0+ | ✅ | 字符集 `utf8mb4`、排序规则 `utf8mb4_unicode_ci` |
| **Redis** | 6.0+ | ⚠️ 可选 | 用于 JWT Token 黑名单、缓存。不装也能跑 |
| **Node.js** | 20.19+（LTS） | ✅ | 仅前端构建需要 |
| **pnpm** | 9.x | ✅ | 前端包管理器 |
| **Composer** | 2.x | ✅ | 后端依赖管理 |

### 1.1 检查环境

```bash
# PHP（确认版本 ≥ 8.0）
php -v

# 检查必需扩展（应全部输出，不报错）
php -m | grep -E "pdo_mysql|mbstring|json|fileinfo"

# MySQL
mysql --version

# Node.js
node -v   # 应 ≥ v20.19

# pnpm
pnpm -v   # 应为 9.x

# Composer
composer -V
```

### 1.2 缺失组件的安装建议

<details>
<summary>macOS（Homebrew）</summary>

```bash
brew install php@8.2 mysql redis node@20 composer
npm install -g pnpm@9
```
</details>

<details>
<summary>Ubuntu / Debian</summary>

```bash
sudo apt update
sudo apt install -y php8.2-cli php8.2-mbstring php8.2-mysql php8.2-json php8.2-fileinfo \
                    mysql-server redis-server nodejs npm composer
sudo npm install -g pnpm@9
```
</details>

<details>
<summary>Windows</summary>

- PHP：[windows.php.net/download](https://windows.php.net/download/)，解压后加入 `PATH`
- MySQL：[dev.mysql.com/downloads/installer](https://dev.mysql.com/downloads/installer/)
- Node.js：[nodejs.org](https://nodejs.org/)（自带 npm）
- Composer：[getcomposer.org/download](https://getcomposer.org/download/)
- Redis：[github.com/tporadowski/redis](https://github.com/tporadowski/redis/releases)（Windows 移植版）

安装完 Node.js 后执行：

```powershell
npm install -g pnpm@9
```
</details>

---

## 2. 获取代码

> 如果你已经拿到代码压缩包或已 `git clone`，**跳过本节**。

```bash
git clone <仓库地址> thinkforge-lite
cd thinkforge-lite
```

项目根目录下应能看到：

```
thinkforge-lite/
├── server/    # 后端 ThinkPHP 8
└── web/       # 前端 Vue 3
```

---

## 3. 后端启动步骤

### 3.1 进入后端目录

```bash
cd server
```

### 3.2 安装 PHP 依赖

```bash
composer install
```

> 💡 **太慢？配置阿里云镜像**
> ```bash
> composer config -g repo.packagist composer https://mirrors.aliyun.com/composer/
> composer install
> ```

### 3.3 配置环境变量

```bash
cp .example.env .env
```

打开 `.env`，**至少修改以下字段**以匹配你本机的环境：

```ini
APP_DEBUG = true                       # 开发期保持 true；生产必须改 false（见第 6 节）

[DATABASE]
TYPE     = mysql
HOSTNAME = 127.0.0.1                   # ← 改成你的 MySQL 主机
DATABASE = thinkforge_lite             # 默认库名，schema.sql 中也是这个，一般无需改
USERNAME = root                        # ← 改成你的 MySQL 账号
PASSWORD = root                        # ← 改成你的 MySQL 密码（本机没密码就留空）
HOSTPORT = 3306                        # ← 改成你的 MySQL 端口
CHARSET  = utf8mb4
PREFIX   = tf_

[REDIS]
HOST     = 127.0.0.1                   # 没装 Redis 可以忽略，不影响启动
PORT     = 6379
PASSWORD =
DB       = 0

[JWT]
SECRET    = thinkforge-lite-default-secret   # ⚠️ 生产必须改！见第 6 节
ISSUER    = thinkforge-lite
ACCESS_TTL  = 7200                      # access_token 有效期（秒），默认 2 小时
REFRESH_TTL = 86400                     # refresh_token 有效期（秒），默认 1 天
```

> ⚠️ **本地开发可以全部保持默认**（前提是 MySQL 用户名/密码也是 `root/root`）。
> **生产部署时** `JWT.SECRET`、`APP_DEBUG`、数据库密码三项**必须修改**。

### 3.4 创建数据库并导入数据

后端目录下有两个 SQL 文件：

| 文件 | 作用 | 必须执行顺序 |
|---|---|:---:|
| `database/schema.sql` | 建库 + 建 13 张表（含 `DROP DATABASE IF EXISTS`） | 1️⃣ 先执行 |
| `database/seed.sql`   | 初始数据（5 个账号、菜单、部门、字典、Demo 案例） | 2️⃣ 后执行 |

```bash
# 1) 建库 + 建表（schema.sql 内部已含 DROP/CREATE DATABASE，无需手动建库）
mysql -uroot -p < database/schema.sql

# 2) 导入初始数据（必须指定库名）
mysql -uroot -p thinkforge_lite < database/seed.sql
```

> 🔁 **重新初始化数据库**：直接再跑一遍上面两条命令即可（`schema.sql` 会先 `DROP DATABASE IF EXISTS`）。

### 3.5 启动后端开发服务器

```bash
php think run -H 0.0.0.0 -p 8001
```

看到如下输出即成功：

```
ThinkPHP Development server is started On <http://0.0.0.0:8001/>
You can exit with `CTRL-C`
```

### 3.6 健康检查

新开一个终端窗口：

```bash
curl http://localhost:8001/
```

应返回 JSON（错误码 404 也算正常，说明路由已加载）：

```json
{
  "code": 0,
  "msg": "...",
  "data": null
}
```

如果返回 HTML 报错页或连接被拒绝，请先看 [第 7 节 FAQ](#7-常见问题faq)。

---

## 4. 前端启动步骤

### 4.1 进入前端目录

```bash
cd web
```

> 从项目根目录算：`cd web`；从后端目录算：`cd ../web`。

### 4.2 安装前端依赖

```bash
pnpm install
```

> 💡 **太慢？配置 npmmirror 镜像**
> ```bash
> pnpm config set registry https://registry.npmmirror.com/
> pnpm install
> ```

### 4.3 启动开发服务器

```bash
pnpm dev
```

Vite 会自动打开浏览器并输出：

```
  VITE v7.x  ready in xxx ms

  ➜  Local:   http://localhost:5189/web/
  ➜  Network: http://x.x.x.x:5189/web/
```

> 📌 访问地址是 **`http://localhost:5189/web`**（注意带 `/web` 前缀，由 `VITE_BASE_URL=/web` 决定），不是 `http://localhost:5189/`。

### 4.4 前端代理说明（无需手动配置）

`web/vite.config.ts` 已内置两条代理规则：

| 浏览器请求前缀 | 代理到 | 用途 |
|---|---|---|
| `/api/v1` | `http://127.0.0.1:8001` | 后端 API |
| `/storage` | `http://127.0.0.1:8001` | 头像、上传的静态文件 |

**代理目标由 `web/.env.development` 的 `VITE_API_BASE_URL` 控制**，默认指向 `http://127.0.0.1:8001`。如果后端不在本机，改这个值即可。

---

## 5. 默认账号

`seed.sql` 预置了 5 个账号，**密码统一为 `admin123`**：

| 用户名 | 密码 | 姓名 | 所属部门 | 备注 |
|---|---|---|---|---|
| **super** | `admin123` | 超级管理员 | 集团总公司 | `is_superuser=1`，**绕过所有权限检查**，开发调试首选 |
| admin | `admin123` | 管理员 | 星辰研发中心 | 普通账号 |
| user | `admin123` | 普通用户 | 星辰市场部 | 普通账号 |
| product | `admin123` | 产品经理 | 创新技术部 | 普通账号 |
| hr | `admin123` | HR 专员 | 技术研发部 | 普通账号 |

> 🔐 **生产环境上线前**，务必：① 修改所有默认账号密码；② 删除 `hr`、`product` 等演示账号。

---

## 6. 生产部署注意事项

### 6.1 后端 `.env` 必改项

```ini
APP_DEBUG = false    # ⚠️ 必须关闭，否则错误信息会暴露敏感路径

[JWT]
SECRET = <随机 32+ 字符串>     # ⚠️ 必须改！用 `openssl rand -hex 32` 生成

[DATABASE]
PASSWORD = <强密码>           # ⚠️ 数据库密码不要用 root/root
```

生成 JWT 密钥：

```bash
openssl rand -hex 32
# 输出示例：7a3f9e2b8c1d4f6a5e9b2c7d8f1a3e6b9c2d5f8a1e4b7c0d3f6a9e2b5c8d1f4a
```

### 6.2 前端 `.env.production` 必改项

打开 `web/.env.production`，**替换占位域名**：

```ini
# 替换为你的真实后端域名（注意协议、端口、是否带 /api 前缀）
VITE_API_BASE_URL = https://your-production-domain.com

# WebSocket（如启用）
VITE_APP_WS_ENDPOINT = wss://your-production-domain.com
```

### 6.3 前端锁屏密钥必改项

打开 `web/.env`，**修改锁屏加密密钥**（默认值是公开的，任何人都能解出锁屏密码）：

```ini
VITE_LOCK_ENCRYPT_KEY = <改成你自己的随机字符串>
```

### 6.4 构建前端静态资源

```bash
cd web
pnpm build
```

产物输出到 `web/dist/`，包含 `index.html` + `js/` + `css/` + `img/` + `fonts/`，**所有资源路径已带 `/web` 前缀**（由 `VITE_BASE_URL` 控制）。

### 6.5 Nginx 最小配置示例

假设：
- 前端域名：`https://example.com`
- 后端域名：`https://api.example.com`
- 后端代码部署在 `/var/www/thinkforge-lite/server`
- 前端 dist 部署在 `/var/www/thinkforge-lite/web/dist`

#### 前端（静态站点）

```nginx
server {
    listen 443 ssl http2;
    server_name example.com;

    ssl_certificate     /etc/ssl/example.com.pem;
    ssl_certificate_key /etc/ssl/example.com.key;

    # 前端 dist（注意 location 末尾的 / 与 alias 配对）
    location /web/ {
        alias /var/www/thinkforge-lite/web/dist/;
        index index.html;
        try_files $uri $uri/ /web/index.html;
    }

    # 根路径重定向到 /web
    location = / {
        return 301 /web/;
    }
}
```

#### 后端（Nginx + PHP-FPM）

```nginx
server {
    listen 443 ssl http2;
    server_name api.example.com;

    ssl_certificate     /etc/ssl/api.example.com.pem;
    ssl_certificate_key /etc/ssl/api.example.com.key;

    root /var/www/thinkforge-lite/server/public;
    index index.php index.html;

    # 上传文件大小限制（头像、附件等）
    client_max_body_size 20m;

    # ThinkPHP 路由：先找静态文件，找不到走 index.php
    location / {
        try_files $uri $uri/ /index.php$uri?$query_string;
    }

    # 静态上传文件（头像等）—— server/public/storage 是软链或真实目录
    location /storage/ {
        root /var/www/thinkforge-lite/server/public;
    }

    # PHP-FPM
    location ~ \.php(.*)$ {
        fastcgi_pass   unix:/run/php/php8.2-fpm.sock;   # 或 127.0.0.1:9000
        fastcgi_index  index.php;
        fastcgi_param  SCRIPT_FILENAME  $document_root$fastcgi_script_name;
        include        fastcgi_params;
    }

    # 禁止访问敏感文件
    location ~ /\.(env|git|htaccess) {
        deny all;
    }
    location ~ /(runtime|vendor|app|config|database)/ {
        deny all;
    }
}
```

### 6.6 文件权限

```bash
# 进入后端目录
cd /var/www/thinkforge-lite/server

# runtime（日志 + 缓存）和 storage（上传文件）必须可写
chmod -R 755 runtime public/storage
chown -R www-data:www-data runtime public/storage
```

---

## 7. 常见问题（FAQ）

### Q1：启动时提示 `address already in use`（端口被占用）？

后端默认 8001、前端默认 5189。谁占了就换谁的端口：

```bash
# macOS / Linux：查看占用进程
lsof -i :8001
lsof -i :5189

# 杀掉占用进程（替换 PID）
kill -9 <PID>
```

或者**改端口**：

- 后端：`php think run -H 0.0.0.0 -p 8002`
- 前端：改 `web/.env` 里的 `VITE_PORT = 5190`，同时把 `web/.env.development` 里的 `VITE_API_BASE_URL` 端口同步改掉

### Q2：数据库连接失败（`SQLSTATE[HY000] [2002] Connection refused`）？

按顺序排查：

1. **MySQL 服务是否启动？**
   ```bash
   # macOS
   brew services list | grep mysql
   # Linux
   systemctl status mysql
   ```
2. **端口对不对？** `.env` 中 `HOSTPORT = 3306`，如果是 Docker 或 MAMP，可能是 3307、33060。
3. **账号密码对不对？** 在命令行先验证：
   ```bash
   mysql -uroot -p
   ```
4. **数据库是否已创建？** schema.sql 执行成功会自动建库，可以登录 MySQL 检查：
   ```sql
   SHOW DATABASES LIKE 'thinkforge_lite';
   ```

### Q3：`pnpm install` 失败（`ERR_PNPM_UNSUPPORTED_ENGINE`）？

通常是 **Node 版本太低**。本项目要求 Node ≥ 20.19。

```bash
node -v   # 必须 ≥ v20.19
```

升级 Node：

```bash
# 用 nvm
nvm install 20
nvm use 20

# 或用 Homebrew
brew install node@20
```

### Q4：`composer install` 失败（缺少 PHP 扩展）？

报错示例：`ext-json is missing`、`ext-pdo_mysql is missing`。

```bash
# 查看已启用扩展
php -m
```

按需安装：

```bash
# Ubuntu / Debian
sudo apt install php8.2-mbstring php8.2-mysql php8.2-fileinfo

# macOS（Homebrew PHP 已内置大部分扩展，缺啥装啥）
# 例如 mbstring 通常已含，fileinfo 也含；pdo_mysql 也含
```

安装后重启 PHP（如果是 PHP-FPM）：

```bash
sudo systemctl restart php8.2-fpm
```

### Q5：登录返回 401（`token signature invalid` 或 `token expired`）？

- **`signature invalid`**：前后端 JWT `SECRET` 不一致。后端 `.env` 中 `JWT.SECRET` 改过，但旧 Token 还在浏览器里。
  - 解决：**清除浏览器 LocalStorage**（F12 → Application → Local Storage → 清空），重新登录。
- **`token expired`**：access_token 过期了（默认 2 小时）。
  - 解决：前端会自动调 `/api/v1/system/auth/refresh` 续期；如果连 refresh_token 也过期了（默认 1 天），重新登录即可。
- **后端改完 `.env` 没重启**：ThinkPHP 开发模式下重启 `php think run` 即可。

### Q6：头像上传失败（`500 Internal Server Error`）？

通常是**文件目录不可写**：

```bash
# 进入后端目录
cd server

# 检查并修复权限
mkdir -p public/storage runtime
chmod -R 755 public/storage runtime

# 如果是 Nginx + PHP-FPM，还要改 owner
chown -R www-data:www-data public/storage runtime
```

另外确认：

- `.env` 的 `[DATABASE]` 配置正确（上传记录会写入 `tf_file` 表）
- `php -m` 中包含 `fileinfo` 扩展（用于读取 MIME）

### Q7：跨域（CORS）问题（控制台报 `Access-Control-Allow-Origin`）？

**本项目后端已内置 `Cors` 中间件**（位置：`server/app/middleware/Cors.php`），开发环境**通常不会**遇到跨域问题。

如果仍然报跨域，可能的原因：

1. **前端直连了后端域名**：`web/.env.development` 里 `VITE_API_URL` 应该是 `/`（走 Vite 代理），不是 `http://127.0.0.1:8001`。
2. **生产 Nginx 没配反向代理**：推荐前端域名下反向代理 `/api/v1` 到后端，避免跨域：
   ```nginx
   location /api/v1/ {
       proxy_pass https://api.example.com/api/v1/;
       proxy_set_header Host $host;
       proxy_set_header X-Real-IP $remote_addr;
   }
   ```
3. **后端 `Cors` 中间件没全局注册**：检查 `app/middleware.php` 是否包含 `\app\middleware\Cors::class`。

---

## 8. 端口规划速查表

| 服务 | 默认端口 | 配置位置 | 说明 |
|:---:|:---:|---|---|
| **前端（Vite dev）** | `5189` | `web/.env` → `VITE_PORT` | 访问地址 `http://localhost:5189/web` |
| **后端（PHP dev）** | `8001` | 启动命令 `-p 8001` | `php think run -H 0.0.0.0 -p 8001` |
| **MySQL** | `3306` | `server/.env` → `HOSTPORT` | MySQL 默认端口 |
| **Redis** | `6379` | `server/.env` → `[REDIS] PORT` | Redis 默认端口，可选 |

> 💡 **开发时只需关心前两个**：5189（前端）和 8001（后端）。
> MySQL 和 Redis 一般保持默认端口，除非本机有冲突。

---

## ✅ 启动检查清单

完成下面所有项即可正常使用：

- [ ] PHP ≥ 8.0，已启用 `pdo_mysql` / `mbstring` / `json` / `fileinfo`
- [ ] MySQL 已启动，能 `mysql -uroot -p` 登录
- [ ] `cd server && composer install` 执行成功
- [ ] `cp .example.env .env` 并按本机 MySQL 配置修改 `[DATABASE]`
- [ ] `mysql -uroot -p < database/schema.sql` 执行成功
- [ ] `mysql -uroot -p thinkforge_lite < database/seed.sql` 执行成功
- [ ] `php think run -H 0.0.0.0 -p 8001` 启动成功
- [ ] `curl http://localhost:8001/` 返回 JSON
- [ ] `cd web && pnpm install` 执行成功
- [ ] `pnpm dev` 启动成功，浏览器自动打开 `http://localhost:5189/web`
- [ ] 用 `super / admin123` 登录成功，能看到首页和菜单

---

## 📚 相关文档

- **[README.md](./README.md)** — 项目总览、功能特性、技术栈
- **[DATABASE.md](./DATABASE.md)** — 13 张表结构、字段说明、关系图
- **[API.md](./API.md)** — 74 个接口清单（按模块分组）

---

如有其他问题，先检查 [FAQ](#7-常见问题faq)，再查看后端 `runtime/log/` 目录下的日志。
