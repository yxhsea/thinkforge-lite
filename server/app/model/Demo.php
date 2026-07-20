<?php
declare(strict_types=1);

namespace app\model;

use think\Model;

/**
 * 示例模型 - 涵盖大多数常用数据类型
 */
class Demo extends Model
{
    protected $name = 'example_demo';
    protected $autoWriteTimestamp = 'datetime';
    protected $createTime = 'created_time';
    protected $updateTime = 'updated_time';
    protected $deleteTime = false;

    protected $hidden = ['is_deleted', 'deleted_time', 'deleted_id'];

    /**
     * 状态文本映射
     */
    public static array $statusText = [
        0 => '启用',
        1 => '停用',
    ];

    public function getStatusTextAttr($value, $data): string
    {
        return self::$statusText[$data['status']] ?? '未知';
    }

    /**
     * JSON 字段写入时编码（数组/对象 → JSON 字符串）
     *
     * 注意：ThinkPHP 8 对数据库 json 类型字段读取时会自动解码为 array，
     *      因此不需要定义 getJsonValAttr —— 定义反而会让访问器拿到 Json 包装对象，
     *      处理不当就返回 null。
     */
    public function setJsonValAttr($value): string
    {
        if (is_array($value) || is_object($value)) {
            return json_encode($value, JSON_UNESCAPED_UNICODE);
        }
        return is_string($value) ? $value : '{}';
    }
}
