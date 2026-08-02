/**
 * 系统配置状态管理模块（模拟数据版本）
 * 
 * 由于字典管理功能已移除，这里提供硬编码的字典数据
 *
 * @module store/modules/dict.store
 */
import { defineStore } from "pinia";
import { ref, computed } from "vue";

// 模拟字典数据
const MOCK_DICT_DATA: Record<string, Array<{ dict_value: string; dict_label: string; dict_type: string; dict_sort: number; dict_type_id: number }>> = {
  sys_user_sex: [
    { dict_value: "1", dict_label: "男", dict_type: "sys_user_sex", dict_sort: 1, dict_type_id: 1 },
    { dict_value: "2", dict_label: "女", dict_type: "sys_user_sex", dict_sort: 2, dict_type_id: 1 },
  ],
  sys_notice_type: [
    { dict_value: "1", dict_label: "通知", dict_type: "sys_notice_type", dict_sort: 1, dict_type_id: 2 },
    { dict_value: "2", dict_label: "公告", dict_type: "sys_notice_type", dict_sort: 2, dict_type_id: 2 },
  ],
};

export const useDictStore = defineStore(
  "dictStore",
  () => {
    const dictData = ref<Record<string, Array<{ dict_value: string; dict_label: string; dict_type: string; dict_sort: number; dict_type_id: number }>>>(MOCK_DICT_DATA);

    const getDictData = computed(() => dictData.value);

    const getDictArray = (type: string): Array<{ dict_value: string; dict_label: string }> => {
      return (dictData.value[type] || [])
        .filter((item) => item.dict_value !== undefined && item.dict_label !== undefined)
        .map((item) => ({
          dict_value: item.dict_value!,
          dict_label: item.dict_label!,
        }));
    };

    async function getDict(types: string[]) {
      // 使用模拟数据，无需请求
      return Promise.resolve();
    }

    function getDictLabel(type: string, value: string | number | undefined) {
      if (value === undefined || value === null || value === "") {
        return "";
      }
      const result = dictData.value[type]?.find((item) => String(item.dict_value) === String(value));
      if (!result) {
        return "";
      }
      const dict_data = {
        dict_value: result.dict_value,
        dict_label: result.dict_label,
        dict_type: result.dict_type,
        dict_sort: result.dict_sort,
        dict_type_id: result.dict_type_id,
      };
      return dict_data;
    }

    function clearDictData() {
      dictData.value = MOCK_DICT_DATA;
    }

    return {
      dictData,
      getDictData,
      getDictArray,
      getDict,
      getDictLabel,
      clearDictData,
    };
  },
  {
    persist: true,
  }
);

export function useDictStoreHook() {
  // 这个函数在 store/index.ts 中被重新导出
  return null as unknown as ReturnType<typeof useDictStore>;
}
