/**
 * 系统配置状态管理模块（模拟数据版本）
 *
 * 由于参数管理功能已移除，这里提供硬编码的配置数据
 *
 * ## 主要功能
 *
 * - 网站基础信息管理（标题、版本、描述）
 * - 网站图标配置（登录背景、favicon、Logo）
 * - 安全隐私配置（服务条款、版权、隐私政策）
 * - 接口安全配置（白名单、黑名单）
 * - 演示环境配置
 *
 * @module store/modules/config.store
 */
import { defineStore } from "pinia";
import { ref } from "vue";

// 模拟配置数据
const MOCK_CONFIG_DATA: Record<string, { config_key: string; config_value: string }> = {
  site_title: { config_key: "site_title", config_value: "ThinkForge Lite" },
  site_description: { config_key: "site_description", config_value: "基于 ThinkPHP8 + Vue3 + TypeScript 构建的企业级中后台解决方案" },
  site_version: { config_key: "site_version", config_value: "1.0.0" },
  demo_mode: { config_key: "demo_mode", config_value: "false" },
};

export const useConfigStore = defineStore(
  "configStore",
  () => {
    const configData = ref<Record<string, { config_key: string; config_value: string }>>(MOCK_CONFIG_DATA);
    const isConfigLoaded = ref(true);
    const configLoading = ref(false);

    async function getConfig(force = false, tenantId = 1) {
      if (configLoading.value) {
        return;
      }
      if (!force && isConfigLoaded.value) {
        return;
      }
      configLoading.value = true;
      try {
        // 使用模拟数据
        configData.value = MOCK_CONFIG_DATA;
        isConfigLoaded.value = true;
      } finally {
        configLoading.value = false;
      }
    }

    return {
      configData,
      isConfigLoaded,
      configLoading,
      getConfig,
    };
  },
  {
    persist: true,
  }
);

export function useConfigStoreHook() {
  return null as unknown as ReturnType<typeof useConfigStore>;
}
