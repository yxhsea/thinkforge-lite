<?php
declare(strict_types=1);

namespace app\controller\api\v1\common;

use app\common\JwtUtil;
use app\common\Result;
use think\Response;

/**
 * 通用文件控制器
 * 路径：/api/v1/common/file/*
 *
 * 当前仅实现头像上传（upload_type=avatar），对齐前端契约：
 * web/src/api/module_system/user.ts -> uploadCurrentUserAvatar()
 *
 * 存储：Filesystem::disk('public') -> public/storage/avatar/<rand>.<ext>
 * 访问：{domain}/storage/avatar/<rand>.<ext>
 */
class FileController
{
    private const MAX_AVATAR_SIZE = 2 * 1024 * 1024; // 2MB（对齐前端 profile.vue 校验）
    private const ALLOWED_MIMES   = ['image/jpeg', 'image/png', 'image/webp', 'image/gif'];

    /**
     * POST /common/file/upload?upload_type=avatar
     * body: multipart/form-data; field=file
     * return: { filename, file_url, file_size, upload_time }
     */
    public function upload(): Response
    {
        $payload = self::auth();
        if (!$payload) return Result::unauthorized();

        $uploadType = request()->get('upload_type', request()->post('upload_type', ''));
        $file       = request()->file('file');

        if (!$file) {
            return Result::error('请选择要上传的文件', 400);
        }

        // 目前仅支持头像类型
        if ($uploadType !== 'avatar') {
            return Result::error('不支持的上传类型', 400);
        }

        if ($file->getSize() > self::MAX_AVATAR_SIZE) {
            return Result::error('文件大小超过限制(2MB)', 400);
        }

        $mime = $file->getMime() ?: (function_exists('mime_content_type')
            ? mime_content_type($file->getPathname()) : '');
        if ($mime && !in_array($mime, self::ALLOWED_MIMES, true)) {
            return Result::error('仅支持 jpg/png/webp/gif 格式', 400);
        }

        // 扩展名从原始文件名取，安全降级
        $ext = strtolower(pathinfo($file->getOriginalName(), PATHINFO_EXTENSION));
        if (!in_array($ext, ['jpg', 'jpeg', 'png', 'webp', 'gif'], true)) {
            $ext = 'png';
        }

        // 生成唯一文件名，避免覆盖
        $safeName = date('YmdHis') . '-' . bin2hex(random_bytes(6)) . '.' . $ext;

        try {
            \think\facade\Filesystem::disk('public')->putFileAs('avatar', $file, $safeName);
        } catch (\Exception $e) {
            return Result::error('上传失败: ' . $e->getMessage(), 500);
        }

        $fileUrl   = '/storage/avatar/' . $safeName;

        return Result::success([
            'filename'    => $safeName,
            'file_url'    => $fileUrl,
            'file_size'   => $file->getSize(),
            'upload_time' => date('Y-m-d H:i:s'),
        ], '上传成功');
    }

    /**
     * 鉴权辅助：从 Authorization 头读取并校验 JWT
     */
    private static function auth(): ?array
    {
        $header = request()->header('authorization', '');
        if (stripos($header, 'Bearer ') !== 0) return null;
        $token = trim(substr($header, 7));
        if ($token === '') return null;
        try {
            $payload = JwtUtil::decode($token);
            return $payload ?: null;
        } catch (\Throwable $e) {
            return null;
        }
    }
}
