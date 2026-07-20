<?php
// 全局中间件（lite 版：仅保留 Cors + Rbac，移除 PluginGuard / AuditLog）
return [
    \app\middleware\Cors::class,
    \app\middleware\Rbac::class,
];
