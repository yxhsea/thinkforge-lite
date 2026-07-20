# ThinkForge Lite 后端 API 接口清单

> 本文档基于 `server/route/app.php` 自动整理,涵盖 ThinkForge Lite 所有对外接口。
> 最后更新: 2026-07-20

---

## 1. 概览

### 1.1 API 基础路径

```
http://{host}/api/v1
```

- 本地开发默认: `http://localhost:8001/api/v1`
- 所有业务接口都挂在 `/api/v1` 前缀下
- 健康检查: `GET /` (根路径,返回项目信息)

### 1.2 认证方式

- **方式**: JWT Bearer Token
- **请求头**:
  ```
  Authorization: Bearer {access_token}
  ```
- Token 通过 `POST /api/v1/system/auth/login` 获取
- Token 过期后通过 `POST /api/v1/system/auth/token/refresh` 刷新
- **公开接口**(无需 Token):
  - `POST /api/v1/system/auth/login`
  - `GET  /api/v1/system/auth/captcha/get`
  - `GET  /api/v1/system/param/info` (站点参数,登录页使用)

### 1.3 统一响应格式

所有接口均通过 `Result` 工具类返回统一 JSON 结构:

```json
{
  "code": 0,
  "message": "success",
  "data": {}
}
```

| 字段 | 类型 | 说明 |
| --- | --- | --- |
| code | int | 业务状态码,0 表示成功 |
| message | string | 提示信息 |
| data | object/array/null | 业务数据 |

### 1.4 错误码说明

| code | HTTP Status | 说明 |
| --- | --- | --- |
| 0 | 200 | 成功 |
| 401 | 401 | 未授权(Token 缺失/失效) |
| 403 | 403 | 禁止访问(无权限) |
| 404 | 404 | 资源不存在 |
| 422 | 422 | 参数校验错误 |
| 500 | 500 | 服务器内部错误 |

> 业务错误码由具体业务模块定义,以上为通用约定。

---

## 2. 认证流程

### 2.1 完整流程

```
1. 获取验证码(可选)   GET  /api/v1/system/auth/captcha/get
2. 用户登录           POST /api/v1/system/auth/login        → 拿到 access_token / refresh_token
3. 携带 Token 请求    在 Header 加 Authorization: Bearer {token}
4. Token 过期        POST /api/v1/system/auth/token/refresh → 续签
5. 退出登录          POST /api/v1/system/auth/logout        → 注销当前 Token
```

### 2.2 curl 示例

**登录:**

```bash
curl -X POST http://localhost:8001/api/v1/system/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "username": "admin",
    "password": "123456",
    "captcha": "abcd",
    "captcha_key": "xxx"
  }'
```

**携带 Token 请求用户信息:**

```bash
curl -X GET http://localhost:8001/system/user/current/info \
  -H "Authorization: Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9..."
```

**刷新 Token:**

```bash
curl -X POST http://localhost:8001/api/v1/system/auth/token/refresh \
  -H "Authorization: Bearer {expired_or_valid_access_token}" \
  -H "Content-Type: application/json" \
  -d '{"refresh_token": "{refresh_token}"}'
```

---

## 3. 接口清单(按模块分组)

> 标注 `🔒` 表示需要认证,`🌐` 表示公开接口。
> 涉及分页/列表的接口,统一遵循第 4 节「通用说明」。

### 3.1 系统认证 `/api/v1/system/auth/*`

| # | 方法 | 路径 | 说明 | 认证 | 关键参数 |
| --- | --- | --- | --- | --- | --- |
| 1 | POST | `/system/auth/login` | 用户登录,返回 Token | 🌐 | body: `username`, `password`, `captcha?`, `captcha_key?` |
| 2 | GET | `/system/auth/captcha/get` | 获取图形验证码 | 🌐 | - |
| 3 | POST | `/system/auth/token/refresh` | 刷新 access_token | 🔒 | body: `refresh_token` |
| 4 | POST | `/system/auth/logout` | 登出(注销当前 Token) | 🔒 | - |
| 5 | GET | `/system/auth/tenants` | 当前用户可用租户列表 | 🔒 | - |
| 6 | POST | `/system/auth/select-tenant` | 选择/切换租户上下文 | 🔒 | body: `tenant_id` |

### 3.2 用户管理 `/api/v1/system/user/*`

| # | 方法 | 路径 | 说明 | 认证 | 关键参数 |
| --- | --- | --- | --- | --- | --- |
| 7 | GET | `/system/user/current/info` | 获取当前登录用户信息 | 🔒 | - |
| 8 | PUT | `/system/user/current/info/update` | 更新当前用户个人信息 | 🔒 | body: `nickname`, `avatar?`, `email?`, `phone?` |
| 9 | PUT | `/system/user/current/password/change` | 当前用户修改密码 | 🔒 | body: `old_password`, `new_password` |
| 10 | GET | `/system/user/list` | 用户列表(支持分页/`dept_id` 过滤) | 🔒 | query: `page_no`, `page_size`, `keyword?`, `dept_id?`, `status?` |
| 11 | GET | `/system/user/detail/:id` | 用户详情 | 🔒 | path: `id` |
| 12 | POST | `/system/user/create` | 创建用户 | 🔒 | body: `username`, `password`, `nickname`, `dept_id`, `role_ids`, `position_ids?`, `email?`, `phone?`, `status?` |
| 13 | PUT | `/system/user/update/:id` | 更新用户 | 🔒 | path: `id`; body: 同 create |
| 14 | DELETE | `/system/user/delete` | 删除用户(批量,软删除) | 🔒 | body: `ids[]` |
| 15 | PATCH | `/system/user/status/batch` | 批量启用/禁用 | 🔒 | body: `ids[]`, `status` |
| 16 | PUT | `/system/user/password/reset/:id` | 重置指定用户密码 | 🔒 | path: `id`; body: `new_password?` |

### 3.3 角色管理 `/api/v1/system/role/*`

| # | 方法 | 路径 | 说明 | 认证 | 关键参数 |
| --- | --- | --- | --- | --- | --- |
| 17 | GET | `/system/role/list` | 角色列表(分页) | 🔒 | query: `page_no`, `page_size`, `keyword?`, `status?` |
| 18 | GET | `/system/role/detail/:id` | 角色详情(含权限) | 🔒 | path: `id` |
| 19 | POST | `/system/role/create` | 创建角色 | 🔒 | body: `name`, `code`, `data_scope?`, `sort?`, `status?`, `remark?` |
| 20 | PUT | `/system/role/update/:id` | 更新角色 | 🔒 | path: `id`; body: 同 create |
| 21 | DELETE | `/system/role/delete` | 删除角色(批量,软删除) | 🔒 | body: `ids[]` |
| 22 | PATCH | `/system/role/status/batch` | 批量改角色状态 | 🔒 | body: `ids[]`, `status` |
| 23 | PUT | `/system/role/permission` | 分配角色权限(菜单) | 🔒 | body: `role_id`, `menu_ids[]` |

### 3.4 菜单管理 `/api/v1/platform/menu/*`

> 注意: 路由前缀是 `platform`(非 `system`),用于兼容前端契约;控制器物理位于 `app/controller/api/v1/system/MenuController`。

| # | 方法 | 路径 | 说明 | 认证 | 关键参数 |
| --- | --- | --- | --- | --- | --- |
| 24 | GET | `/platform/menu/tree` | 菜单树(用于路由/权限渲染) | 🔒 | query: `status?` |
| 25 | POST | `/platform/menu/list` | 菜单列表(分页/筛选) | 🔒 | body: `keyword?`, `status?`, `parent_id?` |
| 26 | GET | `/platform/menu/detail/:id` | 菜单详情 | 🔒 | path: `id` |
| 27 | POST | `/platform/menu/create` | 创建菜单 | 🔒 | body: `parent_id`, `name`, `type`, `path?`, `component?`, `icon?`, `permission?`, `sort?`, `status?` |
| 28 | PUT | `/platform/menu/update/:id` | 更新菜单 | 🔒 | path: `id`; body: 同 create |
| 29 | DELETE | `/platform/menu/delete` | 删除菜单(批量,软删除) | 🔒 | body: `ids[]` |
| 30 | PATCH | `/platform/menu/status/batch` | 批量改菜单状态 | 🔒 | body: `ids[]`, `status` |

### 3.5 部门管理 `/api/v1/system/dept/*` (树形)

| # | 方法 | 路径 | 说明 | 认证 | 关键参数 |
| --- | --- | --- | --- | --- | --- |
| 31 | GET | `/system/dept/tree` | 部门树结构 | 🔒 | query: `keyword?`, `status?` |
| 32 | GET | `/system/dept/detail/:id` | 部门详情 | 🔒 | path: `id` |
| 33 | POST | `/system/dept/create` | 创建部门 | 🔒 | body: `parent_id`, `name`, `sort?`, `leader?`, `phone?`, `email?`, `status?` |
| 34 | PUT | `/system/dept/update/:id` | 更新部门 | 🔒 | path: `id`; body: 同 create |
| 35 | DELETE | `/system/dept/delete` | 删除部门(批量,软删除) | 🔒 | body: `ids[]` |
| 36 | PATCH | `/system/dept/status/batch` | 批量改部门状态 | 🔒 | body: `ids[]`, `status` |

### 3.6 岗位管理 `/api/v1/system/position/*`

| # | 方法 | 路径 | 说明 | 认证 | 关键参数 |
| --- | --- | --- | --- | --- | --- |
| 37 | GET | `/system/position/list` | 岗位列表(分页) | 🔒 | query: `page_no`, `page_size`, `keyword?`, `status?` |
| 38 | GET | `/system/position/detail/:id` | 岗位详情 | 🔒 | path: `id` |
| 39 | POST | `/system/position/create` | 创建岗位 | 🔒 | body: `name`, `code`, `sort?`, `status?`, `remark?` |
| 40 | PUT | `/system/position/update/:id` | 更新岗位 | 🔒 | path: `id`; body: 同 create |
| 41 | DELETE | `/system/position/delete` | 删除岗位(批量,软删除) | 🔒 | body: `ids[]` |
| 42 | PATCH | `/system/position/status/batch` | 批量改岗位状态 | 🔒 | body: `ids[]`, `status` |

### 3.7 字典管理

#### 3.7.1 字典类型 `/api/v1/system/dict/type/*`

| # | 方法 | 路径 | 说明 | 认证 | 关键参数 |
| --- | --- | --- | --- | --- | --- |
| 43 | GET | `/system/dict/type/list` | 字典类型列表(分页) | 🔒 | query: `page_no`, `page_size`, `keyword?`, `status?` |
| 44 | GET | `/system/dict/type/optionselect` | 字典类型下拉选项 | 🔒 | - |
| 45 | GET | `/system/dict/type/detail/:id` | 字典类型详情 | 🔒 | path: `id` |
| 46 | POST | `/system/dict/type/create` | 创建字典类型 | 🔒 | body: `name`, `type`, `status?`, `remark?` |
| 47 | PUT | `/system/dict/type/update/:id` | 更新字典类型 | 🔒 | path: `id`; body: 同 create |
| 48 | DELETE | `/system/dict/type/delete` | 删除字典类型(批量,软删除) | 🔒 | body: `ids[]` |
| 49 | PATCH | `/system/dict/type/status/batch` | 批量改字典类型状态 | 🔒 | body: `ids[]`, `status` |

#### 3.7.2 字典数据 `/api/v1/system/dict/data/*`

| # | 方法 | 路径 | 说明 | 认证 | 关键参数 |
| --- | --- | --- | --- | --- | --- |
| 50 | GET | `/system/dict/data/list` | 字典数据列表(分页) | 🔒 | query: `page_no`, `page_size`, `dict_type?`, `keyword?`, `status?` |
| 51 | GET | `/system/dict/data/detail/:id` | 字典数据详情 | 🔒 | path: `id` |
| 52 | POST | `/system/dict/data/create` | 创建字典数据 | 🔒 | body: `dict_type`, `label`, `value`, `sort?`, `status?`, `remark?` |
| 53 | PUT | `/system/dict/data/update/:id` | 更新字典数据 | 🔒 | path: `id`; body: 同 create |
| 54 | DELETE | `/system/dict/data/delete` | 删除字典数据(批量,软删除) | 🔒 | body: `ids[]` |
| 55 | PATCH | `/system/dict/data/status/batch` | 批量改字典数据状态 | 🔒 | body: `ids[]`, `status` |
| 56 | GET | `/system/dict/data/info/:dict_type` | 按 `dict_type` 查询字典数据集合 | 🔒 | path: `dict_type` |

### 3.8 参数配置 `/api/v1/system/param/*`

> ⚠️ `/system/param/info` 为**公开接口**,前端登录页用于显示站点参数(站点名/Logo/版本等),**不需要 Token**。

| # | 方法 | 路径 | 说明 | 认证 | 关键参数 |
| --- | --- | --- | --- | --- | --- |
| 57 | GET | `/system/param/info` | 站点参数信息(公开,登录页使用) | 🌐 | - |
| 58 | GET | `/system/param/list` | 参数列表(分页) | 🔒 | query: `page_no`, `page_size`, `keyword?`, `status?` |
| 59 | GET | `/system/param/detail/:id` | 参数详情 | 🔒 | path: `id` |
| 60 | POST | `/system/param/create` | 创建参数 | 🔒 | body: `name`, `key`, `value`, `type?`, `status?`, `remark?` |
| 61 | PUT | `/system/param/update/:id` | 更新参数 | 🔒 | path: `id`; body: 同 create |
| 62 | DELETE | `/system/param/delete` | 删除参数(批量,软删除) | 🔒 | body: `ids[]` |
| 63 | PATCH | `/system/param/status/batch` | 批量改参数状态 | 🔒 | body: `ids[]`, `status` |

### 3.9 通知公告 `/api/v1/system/notice/*`

| # | 方法 | 路径 | 说明 | 认证 | 关键参数 |
| --- | --- | --- | --- | --- | --- |
| 64 | GET | `/system/notice/panel` | 首页面板公告 | 🔒 | - |
| 65 | GET | `/system/notice/unread-count` | 当前用户未读公告数 | 🔒 | - |
| 66 | GET | `/system/notice/list` | 公告列表(管理端,分页) | 🔒 | query: `page_no`, `page_size`, `keyword?`, `type?`, `status?` |
| 67 | GET | `/system/notice/available` | 可见公告列表(用户端) | 🔒 | query: `type?` |
| 68 | GET | `/system/notice/detail/:id` | 公告详情 | 🔒 | path: `id` |
| 69 | POST | `/system/notice/create` | 创建公告 | 🔒 | body: `title`, `type`, `content`, `status?`, `receive_user_ids?` |
| 70 | PUT | `/system/notice/update/:id` | 更新公告 | 🔒 | path: `id`; body: 同 create |
| 71 | DELETE | `/system/notice/delete` | 删除公告(批量,软删除) | 🔒 | body: `ids[]` |
| 72 | PATCH | `/system/notice/status/batch` | 批量改公告状态 | 🔒 | body: `ids[]`, `status` |
| 73 | POST | `/system/notice/read/:id` | 标记单条已读 | 🔒 | path: `id` |
| 74 | POST | `/system/notice/read-all` | 全部标记已读 | 🔒 | - |
| 75 | POST | `/system/notice/export` | 导出公告 | 🔒 | body: 筛选条件 |

### 3.10 日志管理

#### 3.10.1 操作日志 `/api/v1/system/log/operation/*`

| # | 方法 | 路径 | 说明 | 认证 | 关键参数 |
| --- | --- | --- | --- | --- | --- |
| 76 | GET | `/system/log/operation/list` | 操作日志列表(分页) | 🔒 | query: `page_no`, `page_size`, `keyword?`, `username?`, `status?`, `start_time?`, `end_time?` |
| 77 | GET | `/system/log/operation/detail/:id` | 操作日志详情 | 🔒 | path: `id` |
| 78 | DELETE | `/system/log/operation/delete` | 删除操作日志(批量) | 🔒 | body: `ids[]` |

#### 3.10.2 登录日志 `/api/v1/system/log/login/*`

| # | 方法 | 路径 | 说明 | 认证 | 关键参数 |
| --- | --- | --- | --- | --- | --- |
| 79 | GET | `/system/log/login/list` | 登录日志列表(分页) | 🔒 | query: `page_no`, `page_size`, `keyword?`, `username?`, `status?`, `start_time?`, `end_time?` |
| 80 | GET | `/system/log/login/detail/:id` | 登录日志详情 | 🔒 | path: `id` |
| 81 | DELETE | `/system/log/login/delete` | 删除登录日志(批量) | 🔒 | body: `ids[]` |

### 3.11 文件上传 `/api/v1/common/file/upload`

> 使用 `multipart/form-data`,字段名 `file`。

| # | 方法 | 路径 | 说明 | 认证 | 关键参数 |
| --- | --- | --- | --- | --- | --- |
| 82 | POST | `/common/file/upload` | 通用文件上传 | 🔒 | form-data: `file` (二进制), `type?` |

### 3.12 案例 Demo `/api/v1/example/demo/*`

> 用于演示 CRUD + 导入导出能力,可作为新模块脚手架参考。

| # | 方法 | 路径 | 说明 | 认证 | 关键参数 |
| --- | --- | --- | --- | --- | --- |
| 83 | GET | `/example/demo/list` | Demo 列表(分页) | 🔒 | query: `page_no`, `page_size`, `keyword?`, `status?` |
| 84 | GET | `/example/demo/detail/:id` | Demo 详情 | 🔒 | path: `id` |
| 85 | POST | `/example/demo/create` | 新建 Demo | 🔒 | body: 业务字段 |
| 86 | PUT | `/example/demo/update/:id` | 更新 Demo | 🔒 | path: `id`; body: 业务字段 |
| 87 | DELETE | `/example/demo/delete` | 删除 Demo(批量,软删除) | 🔒 | body: `ids[]` |
| 88 | PATCH | `/example/demo/available/setting` | 批量启用/禁用 | 🔒 | body: `ids[]`, `status` |
| 89 | POST | `/example/demo/export` | 导出 Demo 数据 | 🔒 | body: 筛选条件 |
| 90 | POST | `/example/demo/import` | 导入 Demo 数据 | 🔒 | form-data: `file` |
| 91 | POST | `/example/demo/download/template` | 下载导入模板 | 🔒 | - |

---

## 4. 通用说明

### 4.1 分页参数

所有列表接口统一使用以下分页参数(Query 或 Body,视方法而定):

| 参数 | 类型 | 默认 | 说明 |
| --- | --- | --- | --- |
| `page_no` | int | 1 | 当前页码,从 1 开始 |
| `page_size` | int | 10 或 20 | 每页条数 |
| `keyword` | string | - | 通用模糊搜索关键字(可选) |
| `status` | int | - | 状态过滤(可选): 通常 `1=启用`, `0=禁用` |

返回结构(以 `Result` 包装):

```json
{
  "code": 0,
  "message": "success",
  "data": {
    "list": [],
    "total": 100,
    "page_no": 1,
    "page_size": 10
  }
}
```

### 4.2 批量操作约定

- **批量删除**: `DELETE /xxx/delete`,Body 携带 `ids` 数组(JSON):
  ```json
  { "ids": [1, 2, 3] }
  ```
- **批量改状态**: `PATCH /xxx/status/batch`,Body:
  ```json
  { "ids": [1, 2, 3], "status": 1 }
  ```

> 部分 HTTP 客户端不支持 DELETE/PATCH 携带 Body,前端可改用 `_method` 或项目约定的方式。

### 4.3 软删除

- 所有 `DELETE` 接口均为**软删除**(写入 `is_deleted = 1` 或等价字段),不会物理删除数据。
- 列表查询默认自动过滤已软删除的记录。
- 如需物理删除或恢复,请联系后端在数据层处理。

### 4.4 时间格式

- 统一使用 ISO 8601 / Unix 时间戳,具体视字段而定。
- 日期范围查询参数: `start_time`、`end_time`。

### 4.5 HTTP 方法语义

| 方法 | 语义 |
| --- | --- |
| GET | 查询(列表/详情/下拉) |
| POST | 创建 / 特殊操作(如登录、导出、已读标记) |
| PUT | 全量更新 / 重置密码 |
| PATCH | 局部更新(如批量改状态) |
| DELETE | 删除(软删除) |

### 4.6 模块前缀速查

| 模块 | 前缀 |
| --- | --- |
| 系统认证 | `/api/v1/system/auth` |
| 用户管理 | `/api/v1/system/user` |
| 角色管理 | `/api/v1/system/role` |
| 菜单管理 | `/api/v1/platform/menu` ⚠️ |
| 部门管理 | `/api/v1/system/dept` |
| 岗位管理 | `/api/v1/system/position` |
| 字典类型 | `/api/v1/system/dict/type` |
| 字典数据 | `/api/v1/system/dict/data` |
| 参数配置 | `/api/v1/system/param` |
| 通知公告 | `/api/v1/system/notice` |
| 操作日志 | `/api/v1/system/log/operation` |
| 登录日志 | `/api/v1/system/log/login` |
| 文件上传 | `/api/v1/common/file` |
| 案例 Demo | `/api/v1/example/demo` |

---

## 5. 统计

- **业务接口总数**: **91** 个(含 `/api/v1` 下的全部业务路由)
- **公开接口**: 3 个(`auth/login`、`auth/captcha/get`、`param/info`)
- **需认证接口**: 88 个
- **健康检查**: 1 个(`GET /`),独立于 `/api/v1` 前缀之外

---

> 文档来源: `server/route/app.php` · 控制器目录: `server/app/controller/api/v1/`
