<?php
declare(strict_types=1);

namespace app\controller\api\v1\system;

use app\common\JwtUtil;
use app\common\Result;
use app\model\User;
use app\model\Menu;
use think\facade\Db;
use think\Response;

/**
 * 用户控制器（lite 版）
 * 路径：/api/v1/system/user/*
 *
 * 改造点：
 *  - 移除 use app\model\TenantPlugin / Plugin（lite 无插件机制）
 *  - 移除 currentInfo() 中"过滤被禁用插件的菜单"分支
 *  - 移除 buildUserContext() 中对 sys_dept / sys_position / sys_user_positions 的查询（lite 无此三张表）
 *  - tenant_id 固定为 1
 */
class UserController
{
    /**
     * GET /system/user/current/info
     */
    public function currentInfo(): Response
    {
        $payload = self::auth();
        if (!$payload) return Result::unauthorized();

        $user = User::with(['roles'])
            ->where('id', (int)($payload['sub'] ?? 0))
            ->where('is_deleted', 0)->find();
        if (!$user) return Result::unauthorized('用户不存在');

        if ((bool)$user->is_superuser) {
            // 超管：直接返回全部启用菜单（lite 版无插件过滤）
            $flat = Menu::where('is_deleted', 0)
                ->where('status', 0)
                ->order('order', 'asc')
                ->select()
                ->toArray();
            $menus = self::buildMenuTree($flat);
        } else {
            $menus = [];
        }

        return Result::success(self::formatUser($user, $menus));
    }

    /**
     * GET /system/user/list?page_no=1&page_size=10&username=&name=&status=
     */
    public function list(): Response
    {
        if (!self::auth()) return Result::unauthorized();

        $req = request();
        $page = max(1, (int)$req->param('page_no', 1));
        $size = min(200, max(1, (int)$req->param('page_size', 10)));

        $q = User::with(['roles'])->where('is_deleted', 0);

        foreach (['username', 'name', 'mobile', 'email'] as $k) {
            $v = trim((string)$req->param($k, ''));
            if ($v !== '') $q->whereLike($k, "%{$v}%");
        }
        if (($status = $req->param('status', null)) !== null && $status !== '') {
            $q->where('status', (int)$status);
        }
        // 按部门筛选（支持父部门包含所有子孙部门的用户）
        $deptId = $req->param('dept_id', null);
        if ($deptId !== null && $deptId !== '') {
            $deptIds = [(int)$deptId];
            // 递归收集所有子孙部门 id（最多 5 层防死循环）
            $pool = $deptIds;
            for ($i = 0; $i < 5 && !empty($pool); $i++) {
                $children = \think\facade\Db::name('sys_dept')
                    ->where('is_deleted', 0)
                    ->whereIn('parent_id', $pool)
                    ->column('id');
                $new = array_diff($children, $deptIds);
                if (empty($new)) break;
                $deptIds = array_merge($deptIds, $new);
                $pool = $new;
            }
            $q->whereIn('dept_id', $deptIds);
        }

        $total = (clone $q)->count();
        $items = $q->order('id', 'desc')
            ->page($page, $size)->select();

        $ctx = self::buildUserContext($items);

        $list = [];
        foreach ($items as $u) {
            $list[] = self::formatUser($u, null, $ctx);
        }

        return Result::success([
            'items'     => $list,
            'total'     => (int)$total,
            'page_no'   => $page,
            'page_size' => $size,
            'has_next'  => $page * $size < (int)$total,
        ]);
    }

    /**
     * GET /system/user/detail/{id}
     */
    public function detail($id): Response
    {
        if (!self::auth()) return Result::unauthorized();

        $user = User::with(['roles'])
            ->where('id', (int)$id)->where('is_deleted', 0)->find();
        if (!$user) return Result::error('用户不存在');

        $ctx = self::buildUserContext([$user]);
        return Result::success(self::formatUser($user, null, $ctx));
    }

    /**
     * POST /system/user/create
     */
    public function create(): Response
    {
        $payload = self::auth();
        if (!$payload) return Result::unauthorized();

        $data = request()->post();
        $username = trim((string)($data['username'] ?? ''));
        $password = (string)($data['password'] ?? '');
        if ($username === '' || $password === '') return Result::error('用户名/密码不能为空');

        if (User::where('username', $username)->where('is_deleted', 0)->count()) {
            return Result::error('用户名已存在');
        }

        Db::startTrans();
        try {
            $user = new User();
            $user->uuid         = 'user-' . uniqid();
            $user->username     = $username;
            $user->password     = password_hash($password, PASSWORD_BCRYPT);
            $user->name         = (string)($data['name'] ?? $username);
            $user->email        = (string)($data['email'] ?? '');
            $user->mobile       = (string)($data['mobile'] ?? '');
            $user->gender       = (string)($data['gender'] ?? '2');
            $user->status       = (int)($data['status'] ?? 0);
            $user->is_superuser = (bool)($data['is_superuser'] ?? false);
            $user->tenant_id    = 1;
            $user->description  = (string)($data['description'] ?? '');
            $user->created_id   = (int)($payload['sub'] ?? 0);
            $user->save();

            // 角色关联
            $roleIds = (array)($data['role_ids'] ?? []);
            if ($roleIds) $user->roles()->attach($roleIds);

            Db::commit();
            return Result::success(['id' => (int)$user->id]);
        } catch (\Throwable $e) {
            Db::rollback();
            return Result::error('创建失败：' . $e->getMessage());
        }
    }

    /**
     * PUT /system/user/update/{id}
     */
    public function update($id): Response
    {
        $payload = self::auth();
        if (!$payload) return Result::unauthorized();

        $user = User::where('id', (int)$id)->where('is_deleted', 0)->find();
        if (!$user) return Result::error('用户不存在');

        $data = request()->put();
        if (empty($data)) $data = request()->post();

        Db::startTrans();
        try {
            foreach (['name', 'email', 'mobile', 'gender', 'description', 'avatar'] as $k) {
                if (array_key_exists($k, $data)) $user->$k = (string)$data[$k];
            }
            if (array_key_exists('is_superuser', $data)) {
                $user->is_superuser = (bool)$data['is_superuser'];
            }
            $user->updated_id = (int)($payload['sub'] ?? 0);
            $user->save();

            if (array_key_exists('role_ids', $data)) {
                $user->roles()->detach();
                $roleIds = (array)$data['role_ids'];
                if ($roleIds) $user->roles()->attach($roleIds);
            }

            Db::commit();
            return Result::success();
        } catch (\Throwable $e) {
            Db::rollback();
            return Result::error('更新失败：' . $e->getMessage());
        }
    }

    /**
     * DELETE /system/user/delete  body: [1,2,3]
     */
    public function delete(): Response
    {
        $payload = self::auth();
        if (!$payload) return Result::unauthorized();

        $ids = (array)request()->getContent(true, 'json') ?: request()->post();
        // JSON body 是纯数组时 ThinkPHP getContent 返回字符串，改用原生解析
        $raw = request()->getContent();
        $decoded = json_decode($raw, true);
        if (is_array($decoded)) $ids = $decoded;
        $ids = array_values(array_filter(array_map('intval', (array)$ids)));

        if (!$ids) return Result::error('参数错误：ids 不能为空');

        // 禁止删除自己/超管
        $selfId = (int)($payload['sub'] ?? 0);
        $ids = array_diff($ids, [$selfId, 1]);
        if (!$ids) return Result::error('不能删除自己或超级管理员');

        User::whereIn('id', $ids)->update([
            'is_deleted'   => 1,
            'deleted_id'   => $selfId,
            'deleted_time' => date('Y-m-d H:i:s'),
        ]);

        return Result::success(['deleted' => count($ids)]);
    }

    /**
     * PATCH /system/user/status/batch  body: {ids:[], status:0|1}
     */
    public function statusBatch(): Response
    {
        if (!self::auth()) return Result::unauthorized();

        $data = json_decode(request()->getContent(), true) ?: request()->post();
        $ids = array_values(array_filter(array_map('intval', (array)($data['ids'] ?? []))));
        $status = (int)($data['status'] ?? 0);
        if (!$ids) return Result::error('参数错误');

        User::whereIn('id', $ids)->update(['status' => $status]);
        return Result::success(['updated' => count($ids)]);
    }

    /**
     * PUT /system/user/password/reset/{id}  body: {password:"xxx"}
     */
    public function resetPassword($id): Response
    {
        $payload = self::auth();
        if (!$payload) return Result::unauthorized();

        $data = json_decode(request()->getContent(), true) ?: request()->put();
        $newPwd = (string)($data['password'] ?? '');
        if (strlen($newPwd) < 6) return Result::error('密码不能少于 6 位');

        $user = User::where('id', (int)$id)->where('is_deleted', 0)->find();
        if (!$user) return Result::error('用户不存在');

        $user->password   = password_hash($newPwd, PASSWORD_BCRYPT);
        $user->updated_id = (int)($payload['sub'] ?? 0);
        $user->save();

        return Result::success();
    }

    /**
     * PUT /system/user/current/password/change
     * body: {old_password, new_password, confirm_password}
     */
    public function changeCurrentPassword(): Response
    {
        $payload = self::auth();
        if (!$payload) return Result::unauthorized();

        $data = json_decode(request()->getContent(), true) ?: request()->put();
        $old = (string)($data['old_password'] ?? '');
        $new = (string)($data['new_password'] ?? '');
        $confirm = (string)($data['confirm_password'] ?? '');

        if ($new !== $confirm) return Result::error('两次输入的新密码不一致');
        if (strlen($new) < 6) return Result::error('新密码不能少于 6 位');

        $user = User::where('id', (int)($payload['sub'] ?? 0))->find();
        if (!$user) return Result::unauthorized();

        if (!password_verify($old, (string)$user->password)) {
            return Result::error('原密码错误');
        }

        $user->password = password_hash($new, PASSWORD_BCRYPT);
        $user->save();

        return Result::success();
    }

    /**
     * PUT /system/user/current/info/update
     */
    public function updateCurrentInfo(): Response
    {
        $payload = self::auth();
        if (!$payload) return Result::unauthorized();

        $data = json_decode(request()->getContent(), true) ?: request()->put();
        $user = User::where('id', (int)($payload['sub'] ?? 0))->find();
        if (!$user) return Result::unauthorized();

        foreach (['name', 'email', 'mobile', 'avatar', 'gender', 'description'] as $k) {
            if (array_key_exists($k, $data)) $user->$k = (string)$data[$k];
        }
        $user->save();

        $ctx = self::buildUserContext([$user]);
        return Result::success(self::formatUser($user, null, $ctx));
    }

    // ============================================================
    // Helpers
    // ============================================================

    /**
     * 认证：Authorization: Bearer <token>
     */
    private static function auth(): ?array
    {
        $auth = (string)request()->header('Authorization', '');
        $token = preg_replace('/^Bearer\s+/i', '', $auth) ?: '';
        return $token !== '' ? JwtUtil::decode($token) : null;
    }

    /**
     * 扁平菜单数组 → 树形结构（按 parent_id 组装）
     */
    private static function buildMenuTree(array $flat, ?int $parentId = null): array
    {
        $tree = [];
        foreach ($flat as $item) {
            $itemParent = $item['parent_id'] !== null ? (int)$item['parent_id'] : null;
            if ($itemParent === $parentId) {
                // title 保留数据库中的中文（不覆盖），仅在空时才回退到 name
                if (empty($item['title'])) {
                    $item['title'] = (string)($item['name'] ?? '');
                }
                $children = self::buildMenuTree($flat, (int)$item['id']);
                if (!empty($children)) $item['children'] = $children;
                $tree[] = $item;
            }
        }
        return $tree;
    }

    /**
     * 统一格式化 User → 数组（含 roles/dept/tenant 信息）
     *
     * lite 版：dept/positions 不参与查询，相关字段恒为空/null
     */
    private static function formatUser($user, array $menus = null, array $ctx = null): array
    {
        $ctx = $ctx ?: ['user' => []];

        $rolesArr = [];
        $roleIds = [];
        $roleNames = [];
        foreach (($user->roles ?? []) as $r) {
            $rolesArr[] = [
                'id' => (int)$r->id, 'name' => (string)$r->name,
                'code' => (string)$r->code, 'status' => (int)$r->status,
            ];
            $roleIds[] = (int)$r->id;
            $roleNames[] = (string)$r->name;
        }

        // lite 版无 dept 表，dept_id 仍保留在数据中，但 dept 对象恒为 null
        $deptId = $user->dept_id ? (int)$user->dept_id : null;
        $deptName = '';
        $deptObj = null;

        // lite 版无 positions 表
        $positions = [];
        $posIds = [];
        $posNames = [];

        // created_by / updated_by
        $createdId = $user->created_id ? (int)$user->created_id : null;
        $updatedId = $user->updated_id ? (int)$user->updated_id : null;
        $createdBy = $createdId ? [
            'id' => $createdId,
            'name' => (string)($ctx['user'][$createdId] ?? ''),
        ] : null;
        $updatedBy = $updatedId ? [
            'id' => $updatedId,
            'name' => (string)($ctx['user'][$updatedId] ?? ''),
        ] : null;

        $out = [
            'id'           => (int)$user->id,
            'uuid'         => (string)$user->uuid,
            'username'     => (string)$user->username,
            'name'         => (string)$user->name,
            'email'        => (string)($user->email ?? ''),
            'mobile'       => (string)($user->mobile ?? ''),
            'avatar'       => (string)($user->avatar ?? ''),
            'gender'       => (string)($user->gender ?? '2'),
            'is_superuser' => (bool)$user->is_superuser,
            'status'       => (int)$user->status,
            'dept_id'      => $deptId,
            'dept_name'    => $deptName,
            'dept'         => $deptObj,
            'tenant_id'    => 1,
            'tenant_name'  => '默认租户',
            'roles'        => $rolesArr,
            'role_ids'     => $roleIds,
            'role_names'   => $roleNames,
            'positions'    => $positions,
            'position_ids' => $posIds,
            'position_names' => $posNames,
            'description'  => (string)($user->description ?? ''),
            'last_login'   => (string)($user->last_login ?? ''),
            'created_by'   => $createdBy,
            'updated_by'   => $updatedBy,
            'created_time' => (string)($user->created_time ?? ''),
            'updated_time' => (string)($user->updated_time ?? ''),
        ];
        if ($menus !== null) $out['menus'] = $menus;

        return $out;
    }

    /**
     * 批量拉取 created_by / updated_by 关联数据，避免 N+1
     *
     * lite 版：移除了 dept/positions 部分（sys_dept / sys_position / sys_user_positions 表均不存在）
     *
     * @param iterable $users 一批 User 模型
     * @return array{user:array}
     */
    private static function buildUserContext(iterable $users): array
    {
        $relIds = [];
        foreach ($users as $u) {
            if ($u->created_id) $relIds[] = (int)$u->created_id;
            if ($u->updated_id) $relIds[] = (int)$u->updated_id;
        }
        $relIds = array_values(array_unique($relIds));

        // user: id => name (for created_by / updated_by)
        $userMap = [];
        if ($relIds) {
            $rows = \think\facade\Db::name('sys_user')
                ->whereIn('id', $relIds)->column('name', 'id');
            foreach ($rows as $id => $name) $userMap[(int)$id] = (string)$name;
        }

        return [
            'user' => $userMap,
        ];
    }
}
