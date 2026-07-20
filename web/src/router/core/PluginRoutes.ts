/**
 * 插件路由加载器（lite 版无插件机制，返回空数组）
 *
 * pro 版通过 import.meta.glob 自动扫描 views/module_*/plugin.ts 实现前后端同步拔插。
 * lite 版只保留 3 个业务页面（用户/角色/菜单），由动态路由通过 ComponentLoader 加载，
 * 这里返回空数组即可，避免 vite 在缺失 plugin.ts 时报警。
 */
import type { AppRouteRecordRaw } from "@utils";

export function loadPluginRoutes(): AppRouteRecordRaw[] {
  return [];
}
