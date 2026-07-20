<?php
declare(strict_types=1);

namespace app\controller\api\v1\system;

use app\common\Captcha;
use app\common\JwtUtil;
use app\common\Result;
use app\model\User;
use think\facade\Cache;
use think\Response;

/**
 * 认证控制器
 * 前缀 /api/v1/system/auth
 */
class Auth
{
    /**
     * POST /system/auth/login
     * Body (multipart/form-data): username, password, captcha?, captcha_key?, remember?, login_type?
     */
    public function login(): Response
    {
        $req = request();
        $username    = (string)$req->param('username', '');
        $password    = (string)$req->param('password', '');
        $captcha     = (string)$req->param('captcha', '');
        $captchaKey  = (string)$req->param('captcha_key', '');

        if ($username === '' || $password === '') {
            return Result::error('用户名或密码不能为空');
        }

        // 验证码校验（仅当用户输入了 captcha 才校验；enable=false 时前端不填，跳过）
        if ($captcha !== '' && !Captcha::verify($captchaKey, $captcha)) {
            return Result::error('验证码错误或已过期');
        }

        /** @var User|null $user */
        $user = User::where('username', $username)
            ->where('is_deleted', 0)
            ->find();

        if (!$user) {
            return Result::error('用户名或密码错误');
        }
        if ((int)$user->status !== 0) {
            return Result::error('账号已被停用');
        }
        if (!password_verify($password, (string)$user->password)) {
            return Result::error('用户名或密码错误');
        }

        // 更新最后登录时间
        $user->last_login = date('Y-m-d H:i:s');
        $user->save();

        // lite 版单租户：tenant_id 固定为 1
        $userArr = [
            'id'           => (int)$user->id,
            'username'     => (string)$user->username,
            'tenant_id'    => 1,
            'is_superuser' => (bool)$user->is_superuser,
        ];
        $access  = JwtUtil::issueAccess($userArr);
        $refresh = JwtUtil::issueRefresh($userArr);

        // 单租户固定返回
        $tenants = [[
            'id'   => 1,
            'name' => '默认租户',
            'code' => 'default',
        ]];

        return Result::success([
            'access_token'  => $access,
            'refresh_token' => $refresh,
            'token_type'    => 'Bearer',
            'expires_in'    => JwtUtil::accessTtl(),
            'tenants'       => $tenants,
        ], '登录成功');
    }

    /**
     * GET /system/auth/captcha/get
     */
    public function captcha(): Response
    {
        return Result::success(Captcha::make());
    }

    /**
     * POST /system/auth/token/refresh
     * Body: { refresh_token }
     */
    public function refresh(): Response
    {
        $refreshToken = (string)request()->param('refresh_token', '');
        $payload = $refreshToken !== '' ? JwtUtil::decode($refreshToken) : null;

        if (!$payload || ($payload['type'] ?? '') !== 'refresh') {
            return Result::tokenExpired('刷新令牌无效或已过期');
        }

        $user = User::where('id', (int)($payload['sub'] ?? 0))
            ->where('is_deleted', 0)
            ->find();
        if (!$user) {
            return Result::tokenExpired('用户不存在');
        }

        $userArr = [
            'id'           => (int)$user->id,
            'username'     => (string)$user->username,
            'tenant_id'    => 1,
            'is_superuser' => (bool)$user->is_superuser,
        ];
        return Result::success([
            'access_token'  => JwtUtil::issueAccess($userArr),
            'refresh_token' => JwtUtil::issueRefresh($userArr),
            'token_type'    => 'Bearer',
            'expires_in'    => JwtUtil::accessTtl(),
        ], '刷新成功');
    }

    /**
     * POST /system/auth/logout
     * Body: { token }
     * 将 token 加入 Redis 黑名单直至过期
     */
    public function logout(): Response
    {
        $token = (string)request()->param('token', '');
        if ($token === '') {
            return Result::success(null, '已退出');
        }
        $payload = JwtUtil::decode($token);
        if ($payload && isset($payload['exp'])) {
            $ttl = max(1, (int)$payload['exp'] - time());
            Cache::store('redis')->set('token_blacklist:' . md5($token), 1, $ttl);
        }
        return Result::success(null, '已退出');
    }

    /**
     * GET /system/auth/tenants
     * 单租户策略：固定返回一个
     */
    public function tenants(): Response
    {
        return Result::success([
            ['id' => 1, 'name' => '默认租户', 'code' => 'default'],
        ]);
    }

    /**
     * POST /system/auth/select-tenant
     * Body: { tenant_id }
     * 单租户策略：忽略入参，回签当前 token
     */
    public function selectTenant(): Response
    {
        $auth = (string)request()->header('Authorization', '');
        $token = preg_replace('/^Bearer\s+/i', '', $auth) ?: '';
        $payload = $token !== '' ? JwtUtil::decode($token) : null;
        if (!$payload) {
            return Result::unauthorized('请先登录');
        }
        $user = User::where('id', (int)($payload['sub'] ?? 0))->find();
        if (!$user) {
            return Result::unauthorized('用户不存在');
        }
        $userArr = [
            'id'           => (int)$user->id,
            'username'     => (string)$user->username,
            'tenant_id'    => 1,
            'is_superuser' => (bool)$user->is_superuser,
        ];
        return Result::success([
            'access_token' => JwtUtil::issueAccess($userArr),
            'token_type'   => 'Bearer',
            'expires_in'   => JwtUtil::accessTtl(),
        ]);
    }
}
