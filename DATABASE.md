# ThinkForge Lite 数据库表结构文档

> 版本: 1.0.0 · 生成时间: 2026-07-20
> Schema 源文件: `server/database/schema.sql`
> Seed 源文件: `server/database/seed.sql`

---

## 1. 概览

### 1.1 数据库基本信息

| 项目 | 值 |
| --- | --- |
| 数据库名 | `thinkforge_lite` |
| 数据库版本 | MySQL 8.0+ |
| 默认字符集 | `utf8mb4` |
| 默认排序规则 | `utf8mb4_unicode_ci` |
| 表前缀 | `tf_` |
| 存储引擎 | `InnoDB` |
| 表数量 | 13 张 |
| 租户模式 | 单租户 (tenant_id 固定为 1) |

### 1.2 表清单速查

| # | 表名 | 用途 | 预置数据量 |
| --- | --- | --- | --- |
| 1 | `tf_platform_menu` | 平台菜单(目录/菜单/按钮/外链) | 67 |
| 2 | `tf_sys_role` | 角色 | 1 |
| 3 | `tf_sys_user` | 用户 | 5 |
| 4 | `tf_sys_user_roles` | 用户-角色关联 | 0 |
| 5 | `tf_sys_role_menus` | 角色-菜单关联 | 80 |
| 6 | `tf_sys_dept` | 部门(树形) | 13 |
| 7 | `tf_sys_position` | 岗位 | 6 |
| 8 | `tf_sys_dict_type` | 字典类型 | 10 |
| 9 | `tf_sys_dict_data` | 字典数据 | 34 |
| 10 | `tf_sys_params` | 系统参数 | 17 |
| 11 | `tf_sys_notice` | 通知公告 | 6 |
| 12 | `tf_sys_log` | 操作日志(操作/登录/登出) | 0 |
| 13 | `tf_example_demo` | 案例演示 | 6 |

---

## 2. 表关系图

### 2.1 核心权限模型 (RBAC)

```
                  tf_sys_dept (部门树)
                        ▲
                        │ N:1
                        │
  tf_platform_menu ◄──(N:N)──► tf_sys_role ◄──(N:N)──► tf_sys_user
                        ▲                              │
                        │                              │
        ┌───────────────┴───────────────┐              │
        │                               │              │
tf_sys_role_menus              tf_sys_user_roles  ─────┘
(role_id, menu_id)             (user_id, role_id)
```

### 2.2 字典模型

```
tf_sys_dict_type  ──────►  tf_sys_dict_data
   (类型 1)       1:N          (多条数据)
   dict_type ←────────────── dict_type(冗余字段)
   id        ←────────────── dict_type_id
```

### 2.3 关系明细

| 关系 | 类型 | 说明 |
| --- | --- | --- |
| `tf_sys_user` ↔ `tf_sys_role` | N:N | 通过 `tf_sys_user_roles` 关联 |
| `tf_sys_role` ↔ `tf_platform_menu` | N:N | 通过 `tf_sys_role_menus` 关联 |
| `tf_sys_user` → `tf_sys_dept` | N:1 | `tf_sys_user.dept_id` → `tf_sys_dept.id` |
| `tf_sys_dept` → `tf_sys_dept` | 自关联 | `parent_id` 指向父部门(树形结构) |
| `tf_platform_menu` → `tf_platform_menu` | 自关联 | `parent_id` 指向父菜单(树形结构) |
| `tf_sys_dict_type` → `tf_sys_dict_data` | 1:N | 通过 `dict_type_id` 关联 |
| `tf_sys_log` → `tf_sys_user` | N:1 | `tf_sys_log.user_id` → `tf_sys_user.id` |

> 注: 所有外键关系均为**逻辑外键**,数据库层未建立物理外键约束 (`FOREIGN_KEY_CHECKS=0`)。

---

## 3. 逐表详解

### 3.1 `tf_platform_menu` 平台菜单表

存储系统所有菜单、目录、按钮权限及外链配置,用于前端路由生成与后端权限校验。

| 字段 | 类型 | Null | Default | Comment |
| --- | --- | --- | --- | --- |
| `id` | int | NO | AUTO_INCREMENT | 主键ID |
| `uuid` | varchar(64) | NO | - | UUID全局唯一标识 |
| `parent_id` | int | YES | NULL | 父菜单ID |
| `name` | varchar(50) | NO | - | 菜单名称 |
| `type` | int | NO | - | 菜单类型(1:目录 2:菜单 3:按钮 4:链接) |
| `order` | int | NO | - | 显示排序 |
| `permission` | varchar(100) | YES | NULL | 权限标识(如 module_system:user:query) |
| `icon` | varchar(50) | YES | NULL | 菜单图标 |
| `route_name` | varchar(100) | YES | NULL | 路由名称 |
| `route_path` | varchar(200) | YES | NULL | 路由路径 |
| `component_path` | varchar(200) | YES | NULL | 组件路径 |
| `redirect` | varchar(200) | YES | NULL | 重定向地址 |
| `hidden` | tinyint(1) | NO | - | 是否隐藏 |
| `keep_alive` | tinyint(1) | NO | - | 是否缓存 |
| `always_show` | tinyint(1) | NO | - | 是否始终显示 |
| `title` | varchar(50) | YES | NULL | 菜单标题 |
| `params` | json | YES | NULL | 路由参数(JSON对象) |
| `affix` | tinyint(1) | NO | - | 是否固定标签页 |
| `client` | varchar(20) | NO | 'pc' | 终端(pc:管理端桌面 app:移动端) |
| `link` | varchar(500) | YES | NULL | 外链地址(仅 type=4) |
| `is_iframe` | tinyint(1) | NO | - | 是否嵌入 iframe |
| `is_hide_tab` | tinyint(1) | NO | - | 是否隐藏标签页 |
| `active_path` | varchar(200) | YES | NULL | 激活菜单路径(用于高亮父级) |
| `show_badge` | tinyint(1) | NO | - | 是否显示红点角标 |
| `show_text_badge` | varchar(20) | YES | NULL | 文字角标内容 |
| `scope` | varchar(20) | NO | 'tenant' | 可见范围(platform:仅平台 tenant:租户可用) |
| `status` | int | NO | - | 状态(0:启动 1:停用) |
| `description` | text | YES | NULL | 备注 |
| `is_deleted` | tinyint(1) | NO | - | 是否已删除 |
| `created_time` | datetime | NO | - | 创建时间 |
| `updated_time` | datetime | NO | - | 更新时间 |
| `deleted_time` | datetime | YES | NULL | 删除时间 |

**索引**:
- PRIMARY KEY (`id`)
- UNIQUE KEY `ix_platform_menu_uuid` (`uuid`)
- KEY `ix_platform_menu_is_deleted` (`is_deleted`)
- KEY `ix_platform_menu_created_time` (`created_time`)
- KEY `ix_platform_menu_id` (`id`)
- KEY `ix_platform_menu_updated_time` (`updated_time`)
- KEY `ix_platform_menu_status` (`status`)
- KEY `ix_platform_menu_deleted_time` (`deleted_time`)
- KEY `ix_platform_menu_parent_id` (`parent_id`)

**预置数据**: 67 条 (首页 1 + 系统 1 + 用户/角色/菜单 + 5 个模块各自的按钮组 + 案例模块 + 详情等)

**关键字段说明**:
- `type`: 1=目录(CATALOG) 2=菜单(MENU) 3=按钮(BUTTON) 4=外链(EXTLINK)
- `permission`: 权限标识串,格式为 `模块:资源:动作`,如 `module_system:user:create`
- `scope`: `platform` 仅平台管理员可见,`tenant` 租户可用
- `client`: 区分 PC 端与移动端菜单

---

### 3.2 `tf_sys_role` 角色表

定义系统角色,作为 RBAC 权限模型的核心。

| 字段 | 类型 | Null | Default | Comment |
| --- | --- | --- | --- | --- |
| `id` | int | NO | AUTO_INCREMENT | 主键ID |
| `uuid` | varchar(64) | NO | - | UUID全局唯一标识 |
| `name` | varchar(64) | NO | - | 角色名称 |
| `code` | varchar(64) | NO | - | 角色编码 |
| `order` | int | NO | - | 显示排序 |
| `status` | int | NO | - | 状态(0:启动 1:停用) |
| `data_scope` | int | NO | - | 数据权限范围(1:仅本人 2:本部门 3:本部门及以下 4:全部 5:自定义) |
| `description` | text | YES | NULL | 备注 |
| `tenant_id` | int | NO | 1 | 租户ID(lite 固定为 1) |
| `created_id` | int | YES | NULL | 创建人ID |
| `updated_id` | int | YES | NULL | 更新人ID |
| `deleted_id` | int | YES | NULL | 删除人ID |
| `is_deleted` | tinyint(1) | NO | 0 | 是否已删除 |
| `created_time` | datetime | NO | - | 创建时间 |
| `updated_time` | datetime | NO | - | 更新时间 |
| `deleted_time` | datetime | YES | NULL | 删除时间 |

**索引**:
- PRIMARY KEY (`id`)
- UNIQUE KEY `tenant_id` (`tenant_id`, `code`) - 租户内角色编码唯一
- UNIQUE KEY `ix_sys_role_uuid` (`uuid`)
- KEY `ix_sys_role_deleted_time`, `ix_sys_role_updated_id`, `ix_sys_role_updated_time`, `ix_sys_role_tenant_id`, `ix_sys_role_created_id`, `ix_sys_role_created_time`, `ix_sys_role_status`, `ix_sys_role_deleted_id`, `ix_sys_role_is_deleted`, `ix_sys_role_id`

**预置数据**: 1 条 (`super_admin` 超级管理员)

**关键字段说明**:
- `code`: 角色编码(租户内唯一),用于程序内识别
- `data_scope`: 控制数据权限范围,详见 [枚举值](#6-重要枚举值)

---

### 3.3 `tf_sys_user` 用户表

存储系统登录账号及用户基本信息。

| 字段 | 类型 | Null | Default | Comment |
| --- | --- | --- | --- | --- |
| `id` | int | NO | AUTO_INCREMENT | 主键ID |
| `uuid` | varchar(64) | NO | - | UUID全局唯一标识 |
| `username` | varchar(64) | NO | - | 用户名/登录账号 |
| `password` | varchar(255) | NO | - | 密码哈希 |
| `name` | varchar(32) | NO | - | 昵称 |
| `mobile` | varchar(11) | YES | NULL | 手机号 |
| `email` | varchar(64) | YES | NULL | 邮箱 |
| `gender` | varchar(1) | YES | NULL | 性别(0:男 1:女 2:未知) |
| `avatar` | varchar(255) | YES | NULL | 头像URL地址 |
| `is_superuser` | tinyint(1) | NO | - | 是否超管 |
| `last_login` | datetime | YES | NULL | 最后登录时间 |
| `gitee_login` | varchar(32) | YES | NULL | Gitee 登录 |
| `github_login` | varchar(32) | YES | NULL | Github 登录 |
| `wx_login` | varchar(32) | YES | NULL | 微信登录 |
| `qq_login` | varchar(32) | YES | NULL | QQ登录 |
| `status` | int | NO | - | 状态(0:启动 1:停用) |
| `description` | text | YES | NULL | 备注 |
| `dept_id` | int | YES | NULL | 部门ID |
| `tenant_id` | int | NO | 1 | 租户ID(lite 固定为 1) |
| `created_id` | int | YES | NULL | 创建人ID |
| `updated_id` | int | YES | NULL | 更新人ID |
| `deleted_id` | int | YES | NULL | 删除人ID |
| `is_deleted` | tinyint(1) | NO | 0 | 是否已删除 |
| `created_time` | datetime | NO | - | 创建时间 |
| `updated_time` | datetime | NO | - | 更新时间 |
| `deleted_time` | datetime | YES | NULL | 删除时间 |

**索引**:
- PRIMARY KEY (`id`)
- UNIQUE KEY `tenant_id` (`tenant_id`, `username`) - 租户内用户名唯一
- UNIQUE KEY `ix_sys_user_uuid` (`uuid`)
- KEY `ix_sys_user_created_time`, `ix_sys_user_updated_id`, `ix_sys_user_status`, `ix_sys_user_updated_time`, `ix_sys_user_deleted_time`, `ix_sys_user_created_id`, `ix_sys_user_id`, `ix_sys_user_deleted_id`, `ix_sys_user_is_deleted`, `ix_sys_user_tenant_id`, `ix_sys_user_dept_id`

**预置数据**: 5 条
- `super` - 超级管理员 (BCrypt 哈希,密码 `admin123`)
- `admin` - 管理员
- `user` - 普通用户
- `product` - 产品经理
- `hr` - HR 专员

**关键字段说明**:
- `password`: 支持多种哈希算法(bcrypt `$2y$` / pbkdf2-sha256)
- `gender`: 字符串类型 '0'/'1'/'2'
- `is_superuser`: 1 表示跳过权限校验的超级管理员

---

### 3.4 `tf_sys_user_roles` 用户-角色关联表

用户与角色的多对多中间表。

| 字段 | 类型 | Null | Default | Comment |
| --- | --- | --- | --- | --- |
| `user_id` | int | NO | - | 用户ID |
| `role_id` | int | NO | - | 角色ID |

**索引**:
- PRIMARY KEY (`user_id`, `role_id`) - 联合主键
- KEY `role_id` (`role_id`)

**预置数据**: 0 条 (seed 未显式插入,默认 super 账号通过 `is_superuser=1` 绕过)

---

### 3.5 `tf_sys_role_menus` 角色-菜单关联表

角色与菜单(含按钮)的多对多中间表,决定该角色可见/可操作的菜单与按钮。

| 字段 | 类型 | Null | Default | Comment |
| --- | --- | --- | --- | --- |
| `role_id` | int | NO | - | 角色ID |
| `menu_id` | int | NO | - | 菜单ID |

**索引**:
- PRIMARY KEY (`role_id`, `menu_id`) - 联合主键
- KEY `menu_id` (`menu_id`)

**预置数据**: 80 条 (全部归属 `super_admin` 角色 id=1)

---

### 3.6 `tf_sys_dept` 部门表(树形)

组织架构部门表,通过 `parent_id` 构建树形层级。

| 字段 | 类型 | Null | Default | Comment |
| --- | --- | --- | --- | --- |
| `id` | int | NO | AUTO_INCREMENT | 主键ID |
| `uuid` | varchar(64) | NO | - | UUID全局唯一标识 |
| `name` | varchar(64) | NO | - | 部门名称 |
| `code` | varchar(64) | NO | - | 部门编码 |
| `parent_id` | int | YES | NULL | 父级部门ID |
| `order` | int | NO | - | 显示排序 |
| `leader` | varchar(32) | YES | NULL | 部门负责人 |
| `phone` | varchar(20) | YES | NULL | 手机 |
| `email` | varchar(128) | YES | NULL | 邮箱 |
| `status` | int | NO | - | 状态(0:启动 1:停用) |
| `description` | text | YES | NULL | 备注 |
| `tenant_id` | int | NO | 1 | 租户ID(lite 固定为 1) |
| `created_id` | int | YES | NULL | 创建人ID |
| `updated_id` | int | YES | NULL | 更新人ID |
| `deleted_id` | int | YES | NULL | 删除人ID |
| `is_deleted` | tinyint(1) | NO | 0 | 是否已删除 |
| `created_time` | datetime | NO | - | 创建时间 |
| `updated_time` | datetime | NO | - | 更新时间 |
| `deleted_time` | datetime | YES | NULL | 删除时间 |

**索引**:
- PRIMARY KEY (`id`)
- UNIQUE KEY `ix_sys_dept_uuid` (`uuid`)
- KEY `ix_sys_dept_created_id`, `ix_sys_dept_deleted_time`, `ix_sys_dept_parent_id`, `ix_sys_dept_is_deleted`, `ix_sys_dept_status`, `ix_sys_dept_deleted_id`, `ix_sys_dept_tenant_id`, `ix_sys_dept_created_time`, `ix_sys_dept_updated_id`, `ix_sys_dept_updated_time`

**预置数据**: 13 条
- 根: 集团总公司 (id=1)
- 星辰研发中心 / 星辰市场部 / 创新产品部 / 创新技术部 (id=2-5)
- 技术研发部 / 产品运营部 / 人力资源部 (id=6-8, parent_id=1)
- 前端组 / 后端组 / 测试组 (id=9-11, parent_id=3)
- 后端开发组 / 前端开发组 (id=12-13, parent_id=6)

**关键字段说明**:
- `parent_id`: NULL 表示根节点;非 NULL 指向父部门 `id`
- `code`: 部门编码,业务唯一标识(如 `TECH`, `HR`)

---

### 3.7 `tf_sys_position` 岗位表

定义组织内的岗位信息。

| 字段 | 类型 | Null | Default | Comment |
| --- | --- | --- | --- | --- |
| `id` | int | NO | AUTO_INCREMENT | 主键ID |
| `uuid` | varchar(64) | NO | - | UUID全局唯一标识 |
| `name` | varchar(64) | NO | - | 岗位名称 |
| `code` | varchar(64) | NO | - | 岗位编码 |
| `order` | int | NO | - | 显示排序 |
| `status` | int | NO | - | 状态(0:启动 1:停用) |
| `description` | text | YES | NULL | 备注 |
| `tenant_id` | int | NO | 1 | 租户ID(lite 固定为 1) |
| `created_id` | int | YES | NULL | 创建人ID |
| `updated_id` | int | YES | NULL | 更新人ID |
| `deleted_id` | int | YES | NULL | 删除人ID |
| `is_deleted` | tinyint(1) | NO | 0 | 是否已删除 |
| `created_time` | datetime | NO | - | 创建时间 |
| `updated_time` | datetime | NO | - | 更新时间 |
| `deleted_time` | datetime | YES | NULL | 删除时间 |

**索引**:
- PRIMARY KEY (`id`)
- UNIQUE KEY `ix_sys_position_uuid` (`uuid`)
- KEY `ix_sys_position_created_time`, `ix_sys_position_status`, `ix_sys_position_updated_id`, `ix_sys_position_updated_time`, `ix_sys_position_created_id`, `ix_sys_position_deleted_time`, `ix_sys_position_deleted_id`, `ix_sys_position_tenant_id`, `ix_sys_position_is_deleted`

**预置数据**: 6 条
- 技术总监 / 高级工程师 / 工程师 / 产品经理 / 运营专员 / HR专员

---

### 3.8 `tf_sys_dict_type` 字典类型表

字典分类表,用于管理枚举值的分类(如性别、状态等)。

| 字段 | 类型 | Null | Default | Comment |
| --- | --- | --- | --- | --- |
| `id` | int | NO | AUTO_INCREMENT | 主键ID |
| `uuid` | varchar(64) | NO | - | UUID全局唯一标识 |
| `dict_name` | varchar(64) | NO | - | 字典名称 |
| `dict_type` | varchar(255) | NO | - | 字典类型 |
| `status` | int | NO | - | 状态(0:启动 1:停用) |
| `description` | text | YES | NULL | 备注 |
| `tenant_id` | int | NO | 1 | 租户ID(lite 固定为 1) |
| `is_deleted` | tinyint(1) | NO | 0 | 是否已删除 |
| `created_time` | datetime | NO | - | 创建时间 |
| `updated_time` | datetime | NO | - | 更新时间 |
| `deleted_time` | datetime | YES | NULL | 删除时间 |

**索引**:
- PRIMARY KEY (`id`)
- UNIQUE KEY `ix_sys_dict_type_uuid` (`uuid`)
- KEY `ix_sys_dict_type_tenant_id`, `ix_sys_dict_type_created_time`, `ix_sys_dict_type_is_deleted`, `ix_sys_dict_type_updated_time`, `ix_sys_dict_type_status`, `ix_sys_dict_type_deleted_time`

**预置数据**: 10 条

| dict_type | dict_name |
| --- | --- |
| `sys_user_sex` | 用户性别 |
| `sys_yes_no` | 系统是否 |
| `sys_common_status` | 系统状态 |
| `sys_notice_type` | 通知类型 |
| `sys_oper_type` | 操作类型 |
| `sys_job_store` | 任务存储器 |
| `sys_job_executor` | 任务执行器 |
| `sys_job_function` | 任务函数 |
| `sys_job_trigger` | 任务触发器 |
| `sys_list_class` | 表格回显样式 |

---

### 3.9 `tf_sys_dict_data` 字典数据表

字典项明细表,与 `tf_sys_dict_type` 一对多关联。

| 字段 | 类型 | Null | Default | Comment |
| --- | --- | --- | --- | --- |
| `id` | int | NO | AUTO_INCREMENT | 主键ID |
| `uuid` | varchar(64) | NO | - | UUID全局唯一标识 |
| `dict_type_id` | int | NO | - | 字典类型ID |
| `dict_type` | varchar(255) | NO | - | 字典类型(冗余) |
| `dict_label` | varchar(255) | NO | - | 字典标签 |
| `dict_value` | varchar(255) | NO | - | 字典键值 |
| `dict_sort` | int | NO | - | 字典排序 |
| `css_class` | varchar(255) | YES | NULL | 样式属性 |
| `list_class` | varchar(255) | YES | NULL | 表格回显样式 |
| `is_default` | tinyint(1) | NO | - | 是否默认 |
| `status` | int | NO | - | 状态(0:启动 1:停用) |
| `description` | text | YES | NULL | 备注 |
| `tenant_id` | int | NO | 1 | 租户ID(lite 固定为 1) |
| `is_deleted` | tinyint(1) | NO | 0 | 是否已删除 |
| `created_time` | datetime | NO | - | 创建时间 |
| `updated_time` | datetime | NO | - | 更新时间 |
| `deleted_time` | datetime | YES | NULL | 删除时间 |

**索引**:
- PRIMARY KEY (`id`)
- UNIQUE KEY `ix_sys_dict_data_uuid` (`uuid`)
- KEY `dict_type_id`, `ix_sys_dict_data_created_time`, `ix_sys_dict_data_deleted_time`, `ix_sys_dict_data_is_deleted`, `ix_sys_dict_data_tenant_id`, `ix_sys_dict_data_status`, `ix_sys_dict_data_updated_time`

**预置数据**: 34 条 (覆盖上述 10 个字典类型)

**关键字段说明**:
- `dict_type_id`: 外键指向 `tf_sys_dict_type.id`
- `dict_type`: 冗余字段,便于直接查询
- `is_default`: 标识该字典项是否为该类型下的默认值

---

### 3.10 `tf_sys_params` 系统参数表

存储系统级配置参数(如登录策略、Token 过期时间等)。

| 字段 | 类型 | Null | Default | Comment |
| --- | --- | --- | --- | --- |
| `id` | int | NO | AUTO_INCREMENT | 主键ID |
| `uuid` | varchar(64) | NO | - | UUID全局唯一标识 |
| `config_name` | varchar(64) | NO | - | 参数名称 |
| `config_key` | varchar(500) | NO | - | 参数键名 |
| `config_value` | varchar(500) | YES | NULL | 参数键值 |
| `config_type` | tinyint(1) | YES | NULL | 系统内置(True:是 False:否) |
| `status` | int | NO | - | 状态(0:启动 1:停用) |
| `description` | text | YES | NULL | 备注 |
| `tenant_id` | int | NO | 1 | 租户ID(lite 固定为 1) |
| `created_id` | int | YES | NULL | 创建人ID |
| `updated_id` | int | YES | NULL | 更新人ID |
| `deleted_id` | int | YES | NULL | 删除人ID |
| `is_deleted` | tinyint(1) | NO | 0 | 是否已删除 |
| `created_time` | datetime | NO | - | 创建时间 |
| `updated_time` | datetime | NO | - | 更新时间 |
| `deleted_time` | datetime | YES | NULL | 删除时间 |

**索引**:
- PRIMARY KEY (`id`)
- UNIQUE KEY `ix_sys_param_uuid` (`uuid`)
- KEY `ix_sys_param_status`, `ix_sys_param_tenant_id`, `ix_sys_param_config_type`, `ix_sys_param_is_deleted`, `ix_sys_param_created_time`, `ix_sys_param_updated_id`, `ix_sys_param_updated_time`, `ix_sys_param_created_id`, `ix_sys_param_deleted_time`, `ix_sys_param_deleted_id`

**预置数据**: 17 条 (关键参数如下)

| config_key | 说明 |
| --- | --- |
| `demo_enable` | 演示模式开关 |
| `ip_white_list` / `ip_black_list` | IP 白/黑名单 |
| `white_api_list_path` | 免登录接口列表 |
| `login_failed_limit` | 登录失败次数限制 |
| `login_lock_time` | 登录锁定时间(分钟) |
| `token_expire_minutes` | Token 过期时间(分钟) |
| `refresh_token_expire_days` | Refresh Token 过期天数 |
| `password_expire_days` | 密码有效期(天) |
| `password_min_length` | 密码最小长度 |
| `captcha_enable` | 是否启用验证码 |
| `operation_log_enable` | 是否记录操作日志 |
| `operation_log_retention_days` | 操作日志保留天数 |
| `login_log_retention_days` | 登录日志保留天数 |
| `file_upload_max_size` | 文件上传大小限制(MB) |
| `ip_location_enable` | 是否启用 IP 归属地查询 |
| `scheduler_status` | 调度器状态 |

---

### 3.11 `tf_sys_notice` 通知公告表

系统通知与公告内容管理。

| 字段 | 类型 | Null | Default | Comment |
| --- | --- | --- | --- | --- |
| `id` | int | NO | AUTO_INCREMENT | 主键ID |
| `uuid` | varchar(64) | NO | - | UUID全局唯一标识 |
| `notice_title` | varchar(64) | NO | - | 公告标题 |
| `notice_type` | varchar(1) | NO | - | 公告类型(1:通知 2:公告) |
| `notice_content` | text | YES | NULL | 公告内容(HTML) |
| `status` | int | NO | - | 状态(0:启动 1:停用) |
| `description` | text | YES | NULL | 备注 |
| `tenant_id` | int | NO | 1 | 租户ID(lite 固定为 1) |
| `created_id` | int | YES | NULL | 创建人ID |
| `updated_id` | int | YES | NULL | 更新人ID |
| `deleted_id` | int | YES | NULL | 删除人ID |
| `is_deleted` | tinyint(1) | NO | 0 | 是否已删除 |
| `created_time` | datetime | NO | - | 创建时间 |
| `updated_time` | datetime | NO | - | 更新时间 |
| `deleted_time` | datetime | YES | NULL | 删除时间 |

**索引**:
- PRIMARY KEY (`id`)
- UNIQUE KEY `ix_sys_notice_uuid` (`uuid`)
- KEY `ix_sys_notice_updated_id`, `ix_sys_notice_status`, `ix_sys_notice_is_deleted`, `ix_sys_notice_updated_time`, `ix_sys_notice_created_time`, `ix_sys_notice_created_id`, `ix_sys_notice_deleted_time`, `ix_sys_notice_deleted_id`, `ix_sys_notice_tenant_id`

**预置数据**: 6 条 (含系统上线公告、维护通知、新功能发布等)

**关键字段说明**:
- `notice_type`: 1=通知 2=公告
- `notice_content`: 存储 HTML 富文本

---

### 3.12 `tf_sys_log` 操作日志表(单表双视图)

统一的日志表,通过 `login_type` 区分操作日志 / 登录日志 / 登出日志,前端按此字段呈现不同视图。

| 字段 | 类型 | Null | Default | Comment |
| --- | --- | --- | --- | --- |
| `id` | int | NO | AUTO_INCREMENT | 主键ID |
| `uuid` | varchar(64) | NO | - | UUID全局唯一标识 |
| `tenant_id` | int | NO | 1 | 租户ID(lite 固定为 1) |
| `user_id` | int | YES | NULL | 用户ID |
| `username` | varchar(64) | YES | NULL | 用户名 |
| `module` | varchar(64) | YES | NULL | 模块 |
| `summary` | varchar(255) | YES | NULL | 操作摘要 |
| `method` | varchar(10) | YES | NULL | 请求方法 |
| `path` | varchar(500) | YES | NULL | 请求路径 |
| `ip` | varchar(64) | YES | NULL | IP地址 |
| `user_agent` | varchar(500) | YES | NULL | User-Agent |
| `params` | text | YES | NULL | 请求参数 |
| `response` | text | YES | NULL | 响应内容 |
| `status_code` | int | YES | NULL | HTTP状态码 |
| `elapsed` | int | YES | NULL | 耗时(ms) |
| `login_type` | varchar(20) | YES | NULL | 日志类型(op:操作 login:登录 logout:登出) |
| `is_deleted` | tinyint(1) | NO | 0 | 是否已删除 |
| `created_time` | datetime | NO | - | 创建时间 |
| `updated_time` | datetime | NO | - | 更新时间 |
| `deleted_time` | datetime | YES | NULL | 删除时间 |

**索引**:
- PRIMARY KEY (`id`)
- UNIQUE KEY `uk_uuid` (`uuid`)
- KEY `idx_tenant` (`tenant_id`)
- KEY `idx_user` (`user_id`)
- KEY `idx_created` (`created_time`)

**预置数据**: 0 条 (运行时产生)

**关键字段说明**:
- `login_type`: 决定日志分类视图
  - `op` - 业务操作日志(增删改查)
  - `login` - 登录日志
  - `logout` - 登出日志
- `elapsed`: 接口耗时,单位毫秒
- `status_code`: HTTP 状态码,用于识别异常请求
- 注: 本表无 `created_id` 等审计字段,改用 `user_id` + `username` 冗余记录

---

### 3.13 `tf_example_demo` 案例演示表

代码生成器示例 / Demo 数据表,展示各种字段类型的标准用法。

| 字段 | 类型 | Null | Default | Comment |
| --- | --- | --- | --- | --- |
| `id` | int | NO | AUTO_INCREMENT | 主键ID |
| `uuid` | varchar(64) | NO | - | UUID全局唯一标识 |
| `name` | varchar(64) | NO | - | 名称 |
| `status` | int | NO | 0 | 状态(0:启用 1:停用) |
| `description` | text | YES | NULL | 备注 |
| `int_val` | int | YES | NULL | 整数 |
| `bigint_val` | bigint | YES | NULL | 大整数 |
| `float_val` | float | YES | NULL | 浮点数 |
| `bool_val` | tinyint(1) | NO | 1 | 布尔型(1:是 0:否) |
| `date_val` | date | YES | NULL | 日期 |
| `time_val` | time | YES | NULL | 时间 |
| `datetime_val` | datetime | YES | NULL | 日期时间 |
| `text_val` | text | YES | NULL | 长文本 |
| `json_val` | json | YES | NULL | 元数据(JSON 格式) |
| `tenant_id` | int | NO | 1 | 租户ID |
| `created_id` | int | YES | NULL | 创建人ID |
| `updated_id` | int | YES | NULL | 更新人ID |
| `deleted_id` | int | YES | NULL | 删除人ID |
| `is_deleted` | tinyint(1) | NO | 0 | 是否已删除 |
| `created_time` | datetime | NO | - | 创建时间 |
| `updated_time` | datetime | NO | - | 更新时间 |
| `deleted_time` | datetime | YES | NULL | 删除时间 |

**索引**:
- PRIMARY KEY (`id`)
- UNIQUE KEY `uk_uuid` (`uuid`)
- KEY `idx_is_deleted` (`is_deleted`)
- KEY `idx_status` (`status`)
- KEY `idx_tenant` (`tenant_id`)
- KEY `idx_created_id` (`created_id`)
- KEY `idx_created_time` (`created_time`)

**预置数据**: 6 条 (含完整数据 5 条 + 测试空值的"测试占位模块"1 条)

**字段类型参考**: 此表为开发参考,覆盖了 int / bigint / float / bool / date / time / datetime / text / json 等常用类型。

---

## 4. 通用字段约定

ThinkForge Lite 的业务表统一包含以下通用字段,用于审计、软删除、租户隔离与全局标识。

| 字段 | 类型 | 默认 | 用途 |
| --- | --- | --- | --- |
| `id` | `int` (AUTO_INCREMENT) | - | 自增主键,业务表主键 |
| `uuid` | `varchar(64)` | - | 全局唯一标识(格式如 `xxx-00000000-0000-0000-0000-000000000001`),所有表均建立 UNIQUE 索引 |
| `tenant_id` | `int` | 1 | 租户 ID,**Lite 版固定为 1**,用于未来向多租户演进 |
| `is_deleted` | `tinyint(1)` | 0 | 软删除标记(0:未删除 1:已删除),查询时需带条件 |
| `created_time` | `datetime` | - | 创建时间 |
| `updated_time` | `datetime` | - | 更新时间 |
| `deleted_time` | `datetime` | NULL | 删除时间(软删除时写入) |
| `created_id` | `int` | NULL | 创建人 ID(关联 `tf_sys_user.id`) |
| `updated_id` | `int` | NULL | 更新人 ID |
| `deleted_id` | `int` | NULL | 删除人 ID |

> **说明**:
> - 关联表(`tf_sys_user_roles` / `tf_sys_role_menus`)与日志表(`tf_sys_log`)不含上述全部通用字段。
> - `tf_platform_menu` 的通用字段中**缺少** `tenant_id` / `created_id` / `updated_id` / `deleted_id`,因其属于平台级共享数据。

---

## 5. 重要枚举值

### 5.1 `tf_platform_menu.type` 菜单类型

| 值 | 常量 | 说明 |
| --- | --- | --- |
| 1 | CATALOG | 目录(可包含子菜单) |
| 2 | MENU | 菜单(实际页面) |
| 3 | BUTTON | 按钮(权限点,不渲染菜单) |
| 4 | EXTLINK | 外部链接 |

### 5.2 `tf_platform_menu.scope` 可见范围

| 值 | 说明 |
| --- | --- |
| `platform` | 仅平台可见 |
| `tenant` | 租户可用 |

### 5.3 `tf_sys_user.gender` 性别

| 值 | 说明 |
| --- | --- |
| `0` | 男 |
| `1` | 女 |
| `2` | 未知 |

### 5.4 通用 `status` 状态字段

适用于 `tf_sys_user` / `tf_sys_role` / `tf_sys_dept` / `tf_sys_position` / `tf_platform_menu` / `tf_sys_dict_type` / `tf_sys_dict_data` / `tf_sys_params` / `tf_sys_notice`。

| 值 | 说明 |
| --- | --- |
| 0 | 启用(正常) |
| 1 | 停用 |

> 注: schema 注释中部分表写作"启动",语义等同"启用"。

### 5.5 `tf_sys_notice.notice_type` 公告类型

| 值 | 说明 |
| --- | --- |
| `1` | 通知 |
| `2` | 公告 |

### 5.6 `tf_sys_log.login_type` 日志类型

| 值 | 说明 |
| --- | --- |
| `op` | 操作日志(业务接口调用) |
| `login` | 登录日志 |
| `logout` | 登出日志 |

### 5.7 `tf_sys_role.data_scope` 数据权限范围

| 值 | 说明 |
| --- | --- |
| 1 | 仅本人 |
| 2 | 本部门 |
| 3 | 本部门及以下 |
| 4 | 全部 |
| 5 | 自定义 |

### 5.8 `tf_example_demo.bool_val` 布尔值

| 值 | 说明 |
| --- | --- |
| 1 | 是 |
| 0 | 否 |

### 5.9 `tf_sys_params.config_type` 是否系统内置

| 值 | 说明 |
| --- | --- |
| 1 (True) | 系统内置 |
| 0 (False) | 用户自定义 |

---

## 6. 初始化说明

### 6.1 初始化步骤

```bash
# 1. 创建表结构 (会重建数据库,生产环境慎用!)
mysql -uroot -p < server/database/schema.sql

# 2. 导入初始数据
mysql -uroot -p thinkforge_lite < server/database/seed.sql
```

### 6.2 默认账号

| 用户名 | 密码 | 角色 |
| --- | --- | --- |
| `super` | `admin123` | 超级管理员 (is_superuser=1) |
| `admin` | 见 seed 哈希 | 管理员 |
| `user` | 见 seed 哈希 | 普通用户 |
| `product` | 见 seed 哈希 | 产品经理 |
| `hr` | 见 seed 哈希 | HR 专员 |

### 6.3 注意事项

- `schema.sql` 会执行 `DROP DATABASE IF EXISTS thinkforge_lite`,**将清空现有数据**,生产环境务必先备份。
- `seed.sql` 必须在 `schema.sql` 执行成功后运行。
- 脚本已设置 `FOREIGN_KEY_CHECKS=0` 与 `UNIQUE_CHECKS=0`,导入顺序敏感。
- 默认字符集为 `utf8mb4 / utf8mb4_unicode_ci`,支持 emoji 与多语言。
- 所有时间字段以服务器时区为准,schema 导入时临时设置 `TIME_ZONE='+00:00'`。
