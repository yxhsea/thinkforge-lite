# ThinkForge Lite

> 基于 **ThinkPHP 8 + Vue 3 + Element Plus** 的开箱即用中后台管理系统。

适合作为企业级项目、个人项目二次开发的起点。自带 RBAC 权限、JWT 认证、部门、岗位、字典、通知、日志、参数配置、文件上传、案例 Demo 等完整业务模块。

---

## ✨ 功能特性

### 核心功能（开箱即用）

| 模块 | 功能点 |
|---|---|
| 用户管理 | 用户 CRUD、批量启停、重置密码、按部门筛选、个人信息维护、头像上传 |
| 角色管理 | 角色 CRUD、角色授权（菜单树 + 按钮权限） |
| 菜单管理 | 树形 CRUD、动态路由、菜单类型（目录/菜单/按钮/外链） |
| 部门管理 | 树形 CRUD、层级展示 |
| 岗位管理 | 岗位 CRUD、状态切换 |
| 字典管理 | 字典类型 + 字典数据双层维护 |
| 参数配置 | 站点参数（公开/私有）动态配置 |
| 通知公告 | 通知/公告发布、已读/未读、面板统计 |
| 日志管理 | 操作日志、登录日志（单表双视图） |
| 案例管理 | Demo 示例（完整 CRUD + 导入/导出/模板下载） |
| 登录认证 | JWT 双 Token、验证码、记住我 |
| 权限控制 | RBAC（路由级 + 按钮级 `v-hasPerm` 指令） |

### 基础设施

- **Fa 组件库**：60+ 通用组件（表格、表单、对话框、搜索栏、图表等）
- **Hooks 体系**：`useTable` / `useCrudDialog` / `useAuth` 等
- **工具函数**：request / auth / download / common
- **主题系统**：暗黑模式、主题色定制、布局切换
- **国际化**：中英文切换
- **Tailwind CSS + Element Plus + Vite**

---

## 🛠 技术栈

### 后端（`server/`）

- **框架**：ThinkPHP 8（PHP 8.0+，推荐 8.1+）
- **ORM**：think-orm 4
- **多应用**：think-multi-app
- **认证**：firebase/php-jwt 7（双 Token：access + refresh）
- **数据库**：MySQL 8.0+（utf8mb4）
- **缓存**：Redis（可选，用于 Token 黑名单）
- **依赖管理**：Composer

### 前端（`web/`）

- **框架**：Vue 3.5（Composition API + `<script setup>`）
- **构建**：Vite 7
- **UI**：Element Plus 2.13
- **状态**：Pinia 3 + `pinia-plugin-persistedstate`
- **路由**：vue-router 5
- **样式**：Tailwind CSS 4 + SCSS
- **国际化**：vue-i18n 11
- **TypeScript** 全量
- **包管理**：pnpm 9（Node ≥ 20.19）

---

## 📁 项目结构

```
thinkforge-lite/
├── README.md                           本文档
├── INSTALL.md                          5 分钟快速启动指南
├── DATABASE.md                         数据库表结构文档
├── API.md                              接口清单（按模块分组）
│
├── server/                             后端 ThinkPHP 8 项目
│   ├── app/
│   │   ├── common/                     工具类:Result / JwtUtil / Captcha / UserRef
│   │   ├── middleware/                 Cors / Rbac（权限校验）
│   │   ├── model/                      11 个模型(User/Role/Menu/Dept/Position/Dict 等)
│   │   ├── controller/api/v1/
│   │   │   ├── system/                 10 个系统模块控制器
│   │   │   │   ├── Auth.php            登录/登出/刷新/验证码
│   │   │   │   ├── UserController.php  用户管理
│   │   │   │   ├── RoleController.php  角色 + 权限分配
│   │   │   │   ├── MenuController.php  菜单管理
│   │   │   │   ├── DeptController.php  部门(树形)
│   │   │   │   ├── PositionController.php
│   │   │   │   ├── DictController.php  字典类型 + 字典数据
│   │   │   │   ├── ParamController.php 系统参数
│   │   │   │   ├── NoticeController.php
│   │   │   │   └── LogController.php   操作日志 + 登录日志
│   │   │   ├── common/
│   │   │   │   └── FileController.php  文件上传(头像等)
│   │   │   └── example/
│   │   │       └── DemoController.php  Demo 案例示例
│   │   └── ...
│   ├── route/app.php                   路由定义(74 个接口)
│   ├── database/
│   │   ├── schema.sql                  13 张表结构(含 DROP/CREATE DATABASE)
│   │   └── seed.sql                    初始数据(账号/菜单/部门/字典/Demo 等)
│   ├── config/                         ThinkPHP 标准配置
│   ├── .example.env                    环境变量模板
│   └── public/index.php                后端入口
│
└── web/                                前端 Vue 3 项目
    ├── package.json
    ├── vite.config.ts                  含 /api/v1 + /storage 代理
    ├── .env                            通用(VITE_PORT=5189 / VITE_BASE_URL=/web)
    ├── .env.development                开发(指向 http://127.0.0.1:8001)
    ├── .env.production                 生产(占位,需替换域名)
    └── src/
        ├── api/                        9 个 API 模块(auth/user/role/menu/dept 等)
        ├── components/                 Fa 组件库(60+ 通用组件)
        ├── hooks/                      useTable / useCrudDialog 等
        ├── utils/                      request / auth / download
        ├── enums/                      枚举定义(MenuTypeEnum 等)
        ├── styles/                     Tailwind + SCSS + EP 主题
        ├── store/                      Pinia(user / tabs / theme 等)
        ├── router/                     静态 + 动态路由
        ├── layouts/                    布局组件
        └── views/                      16 个业务页面
            ├── dashboard/home/         首页
            ├── module_system/          系统(登录/用户/角色/部门/岗位/字典/参数/通知/日志)
            ├── module_platform/menu/   菜单管理
            ├── module_example/demo/    Demo 案例
            ├── fastlink/current/       个人中心(头像上传)
            └── exception/              401/403/404/500
```

---

## 🚀 5 分钟启动

详见 **[INSTALL.md](./INSTALL.md)**,核心步骤:

```bash
# 1. 启动后端
cd server
composer install
cp .example.env .env                       # 编辑 .env 改数据库配置
mysql -uroot -p < database/schema.sql      # 建库 + 建表
mysql -uroot -p thinkforge_lite < database/seed.sql   # 导入初始数据
php think run -H 0.0.0.0 -p 8001           # 启动(注意端口 8001)

# 2. 启动前端
cd ../web
pnpm install
pnpm dev                                   # 默认监听 5189 端口
```

访问 [http://localhost:5189/web](http://localhost:5189/web) → 用 `super / admin123` 登录。

---

## 🔑 默认账号

初始数据预置 5 个用户,均可登录:

| 用户名 | 密码 | 姓名 | 部门 | 备注 |
|---|---|---|---|---|
| **super** | `admin123` | 超级管理员 | 集团总公司 | `is_superuser=1`,绕过所有权限检查 |
| admin | `admin123` | 管理员 | 星辰研发中心 | 普通用户 |
| user | `admin123` | 普通用户 | 星辰市场部 | 普通用户 |
| product | `admin123` | 产品经理 | 创新技术部 | 普通用户 |
| hr | `admin123` | HR 专员 | 技术研发部 | 普通用户 |

> 生产部署请**立即修改密码**或删除多余账号!

---

## 📚 核心概念

### RBAC 权限模型

```
User ── N:N ── Role ── N:N ── Menu(含权限标识 permission)
```

- **路由级权限**：菜单表 `permission` 字段标识,`Rbac.php` 中间件校验
- **按钮级权限**：`v-hasPerm` 指令,例:`<el-button v-hasPerm="'module_system:user:create'">`
- **动态路由**：登录后由 `GET /api/v1/system/user/current/info` 返回菜单树,前端动态注册

**菜单类型(type 字段)**:

| 值 | 名称 | 说明 |
|---|---|---|
| 1 | CATALOG | 目录(可包含子菜单) |
| 2 | MENU | 菜单(对应一个页面) |
| 3 | BUTTON | 按钮(仅用于权限标识,不显示) |
| 4 | EXTLINK | 外链 |

### JWT 认证流程

```
1. POST /api/v1/system/auth/login        → 返回 access_token + refresh_token
2. GET  /api/v1/system/user/current/info → 携带 Bearer Token 获取用户信息+菜单
3. POST /api/v1/system/auth/refresh       → access_token 过期时用 refresh_token 换新
4. POST /api/v1/system/auth/logout        → 登出
```

- **access_token** 默认 2 小时(`JWT.ACCESS_TTL=7200`)
- **refresh_token** 默认 1 天(`JWT.REFRESH_TTL=86400`)
- **issuer**:`thinkforge-lite`(`JWT.ISSUER`),生产**必须修改 JWT.SECRET**

---

## 📖 文档导航

- **[INSTALL.md](./INSTALL.md)** — 详细安装步骤、环境要求、常见问题
- **[DATABASE.md](./DATABASE.md)** — 13 张表结构、字段说明、关系图
- **[API.md](./API.md)** — 74 个接口清单(按模块分组)

---

## ⚙️ 环境要求

| 组件 | 版本 | 说明 |
|---|---|---|
| PHP | 8.0+ | 推荐 8.1+(需启用 `pdo_mysql`、`mbstring`、`json`) |
| MySQL | 8.0+ | 字符集 `utf8mb4` |
| Redis | 6.0+ | 可选,用于 Token 黑名单 |
| Node.js | 20.19+ | 推荐使用 LTS 版本 |
| pnpm | 9.x | 前端包管理器 |
| Composer | 2.x | 后端依赖管理 |

---

## 📄 License

[MIT](./LICENSE)

---

## 🔗 相关项目

ThinkForge 提供 4 个版本,按需选择:

| 版本 | 定位 | 多租户 | 适用场景 |
|---|---|:---:|---|
| **Lite** 👈(本项目) | 完整功能单机版 | ❌ | 中小企业、二次开发 |
| **Plus** | 全功能内置版 | ❌ | 中小企业单机部署 |
| **Plugin** | 插件化架构 | ❌ | 灵活定制、按需启停 |
| **SaaS** | 多租户 SaaS | ✅ | SaaS 平台底座 |
