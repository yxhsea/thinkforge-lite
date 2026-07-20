<?php
declare(strict_types=1);

namespace app\controller\api\v1\example;

use app\common\JwtUtil;
use app\common\Result;
use app\common\UserRef;
use app\model\Demo;
use think\Response;

/**
 * 案例管理（示例 CRUD）
 * 路径：/api/v1/example/demo/*
 * 前端契约：web/src/api/module_example/demo.ts
 */
class DemoController
{
    /** 允许在 create/update 中写入的业务字段 */
    private const FIELDS = [
        'name', 'status', 'description',
        'int_val', 'bigint_val', 'float_val', 'bool_val',
        'date_val', 'time_val', 'datetime_val',
        'text_val', 'json_val',
    ];

    public function list(): Response
    {
        if (!self::auth()) return Result::unauthorized();

        $q = request()->get();
        $page = max(1, (int)($q['page_no'] ?? 1));
        $size = min(100, max(1, (int)($q['page_size'] ?? 10)));

        $query = Demo::where('is_deleted', 0);

        if (!empty($q['name'])) {
            $query = $query->whereLike('name', '%' . $q['name'] . '%');
        }
        if (isset($q['status']) && $q['status'] !== '' && $q['status'] !== 'null') {
            $query = $query->where('status', (int)$q['status']);
        }

        $total = (clone $query)->count();
        $rows = $query->order('id', 'desc')
            ->page($page, $size)
            ->select()
            ->toArray();

        $userMap = UserRef::collect($rows);
        foreach ($rows as &$row) {
            $row['created_by'] = UserRef::object($row['created_id'] ? (int)$row['created_id'] : null, $userMap);
            $row['updated_by'] = UserRef::object($row['updated_id'] ? (int)$row['updated_id'] : null, $userMap);
        }
        unset($row);

        return Result::success([
            'items'     => $rows,
            'total'     => $total,
            'page_no'   => $page,
            'page_size' => $size,
            'has_next'  => $page * $size < $total,
        ]);
    }

    public function detail($id): Response
    {
        if (!self::auth()) return Result::unauthorized();

        $demo = Demo::where('id', (int)$id)->where('is_deleted', 0)->find();
        if (!$demo) return Result::error('案例不存在');

        $data = $demo->toArray();
        $userMap = UserRef::collect([$data]);
        $data['created_by'] = UserRef::object($data['created_id'] ? (int)$data['created_id'] : null, $userMap);
        $data['updated_by'] = UserRef::object($data['updated_id'] ? (int)$data['updated_id'] : null, $userMap);

        return Result::success($data);
    }

    public function create(): Response
    {
        $payload = self::auth();
        if (!$payload) return Result::unauthorized();

        $data = json_decode(request()->getContent(), true) ?: request()->post();
        if (!$data) return Result::error('参数不能为空');
        if (empty($data['name'])) return Result::error('名称不能为空');

        $row = self::pickFields($data);
        // 默认值
        $row['bool_val'] = $row['bool_val'] ?? true;
        $row['status']   = $row['status']   ?? 0;
        $row['uuid']       = self::uuid();
        $row['created_id'] = (int)($payload['sub'] ?? 0);
        $row['updated_id'] = (int)($payload['sub'] ?? 0);

        $demo = Demo::create($row);
        return Result::success(['id' => $demo->id]);
    }

    public function update($id): Response
    {
        $payload = self::auth();
        if (!$payload) return Result::unauthorized();

        $demo = Demo::where('id', (int)$id)->where('is_deleted', 0)->find();
        if (!$demo) return Result::error('案例不存在');

        $data = json_decode(request()->getContent(), true) ?: request()->put();
        if (!$data) return Result::error('参数不能为空');

        $row = self::pickFields($data);
        $row['updated_id'] = (int)($payload['sub'] ?? 0);
        $demo->save($row);

        return Result::success();
    }

    public function delete(): Response
    {
        $payload = self::auth();
        if (!$payload) return Result::unauthorized();

        $raw = request()->getContent();
        $decoded = json_decode($raw, true);
        $ids = is_array($decoded) ? $decoded : request()->post();
        $ids = array_values(array_filter(array_map('intval', (array)$ids)));
        if (!$ids) return Result::error('参数错误：ids 不能为空');

        Demo::whereIn('id', $ids)->update([
            'is_deleted'   => 1,
            'deleted_time' => date('Y-m-d H:i:s'),
            'deleted_id'   => (int)($payload['sub'] ?? 0),
        ]);

        return Result::success(['deleted' => count($ids)]);
    }

    public function statusBatch(): Response
    {
        $payload = self::auth();
        if (!$payload) return Result::unauthorized();

        $data = json_decode(request()->getContent(), true) ?: request()->post();
        $ids = array_values(array_filter(array_map('intval', (array)($data['ids'] ?? []))));
        $status = (int)($data['status'] ?? 0);
        if (!$ids) return Result::error('参数错误');

        Demo::whereIn('id', $ids)->where('is_deleted', 0)->update([
            'status'     => $status,
            'updated_id' => (int)($payload['sub'] ?? 0),
        ]);

        return Result::success(['updated' => count($ids)]);
    }

    /** 导出占位（与前端契约对齐） */
    public function export(): Response
    {
        if (!self::auth()) return Result::unauthorized();
        return Result::success(true, '导出功能暂未实现');
    }

    /** 导入占位（与前端契约对齐） */
    public function import(): Response
    {
        if (!self::auth()) return Result::unauthorized();
        return Result::success('ok', '导入功能暂未实现');
    }

    /** 下载导入模板占位（与前端契约对齐） */
    public function downloadTemplate(): Response
    {
        if (!self::auth()) return Result::unauthorized();
        return Result::success(true, '模板下载暂未实现');
    }

    // ==================== 辅助 ====================
    private static function pickFields(array $data): array
    {
        $row = [];
        foreach (self::FIELDS as $k) {
            if (array_key_exists($k, $data)) $row[$k] = $data[$k];
        }
        return $row;
    }

    private static function uuid(): string
    {
        $b = random_bytes(16);
        $b[6] = chr((ord($b[6]) & 0x0f) | 0x40);
        $b[8] = chr((ord($b[8]) & 0x3f) | 0x80);
        return vsprintf('%s%s-%s-%s-%s-%s%s%s', str_split(bin2hex($b), 4));
    }

    private static function auth(): ?array
    {
        $auth = (string)request()->header('Authorization', '');
        $token = preg_replace('/^Bearer\s+/i', '', $auth) ?: '';
        return $token !== '' ? JwtUtil::decode($token) : null;
    }
}
