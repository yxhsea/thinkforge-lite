<?php
use think\facade\Route;

/**
 * ThinkForge Lite 路由表
 *
 * - 业务前缀：/api/v1
 * - 控制器位置：app/controller/api/v1/system/（4 个：Auth/UserController/RoleController/MenuController）
 * - Menu 路由保持 /platform/menu/* 前缀以兼容前端契约；控制器物理位置在 system/ 目录
 */

Route::group('api/v1', function () {

    Route::group('system', function () {
        // Auth
        Route::post('auth/login',           'api.v1.system.Auth/login');
        Route::get ('auth/captcha/get',     'api.v1.system.Auth/captcha');
        Route::post('auth/token/refresh',   'api.v1.system.Auth/refresh');
        Route::post('auth/logout',          'api.v1.system.Auth/logout');
        Route::get ('auth/tenants',         'api.v1.system.Auth/tenants');
        Route::post('auth/select-tenant',   'api.v1.system.Auth/selectTenant');

        // User
        Route::get   ('user/current/info',              'api.v1.system.UserController/currentInfo');
        Route::put   ('user/current/info/update',       'api.v1.system.UserController/updateCurrentInfo');
        Route::put   ('user/current/password/change',   'api.v1.system.UserController/changeCurrentPassword');
        Route::get   ('user/list',                      'api.v1.system.UserController/list');
        Route::get   ('user/detail/:id',                'api.v1.system.UserController/detail');
        Route::post  ('user/create',                    'api.v1.system.UserController/create');
        Route::put   ('user/update/:id',                'api.v1.system.UserController/update');
        Route::delete('user/delete',                    'api.v1.system.UserController/delete');
        Route::patch ('user/status/batch',              'api.v1.system.UserController/statusBatch');
        Route::put   ('user/password/reset/:id',        'api.v1.system.UserController/resetPassword');

        // Role
        Route::get   ('role/list',                       'api.v1.system.RoleController/list');
        Route::get   ('role/detail/:id',                 'api.v1.system.RoleController/detail');
        Route::post  ('role/create',                     'api.v1.system.RoleController/create');
        Route::put   ('role/update/:id',                 'api.v1.system.RoleController/update');
        Route::delete('role/delete',                     'api.v1.system.RoleController/delete');
        Route::patch ('role/status/batch',               'api.v1.system.RoleController/statusBatch');
        Route::put   ('role/permission',                 'api.v1.system.RoleController/permission');

        // Dept（树形）
        Route::get   ('dept/tree',                 'api.v1.system.DeptController/tree');
        Route::get   ('dept/detail/:id',           'api.v1.system.DeptController/detail');
        Route::post  ('dept/create',               'api.v1.system.DeptController/create');
        Route::put   ('dept/update/:id',           'api.v1.system.DeptController/update');
        Route::delete('dept/delete',               'api.v1.system.DeptController/delete');
        Route::patch ('dept/status/batch',         'api.v1.system.DeptController/statusBatch');

        // Position
        Route::get   ('position/list',              'api.v1.system.PositionController/list');
        Route::get   ('position/detail/:id',        'api.v1.system.PositionController/detail');
        Route::post  ('position/create',            'api.v1.system.PositionController/create');
        Route::put   ('position/update/:id',        'api.v1.system.PositionController/update');
        Route::delete('position/delete',            'api.v1.system.PositionController/delete');
        Route::patch ('position/status/batch',      'api.v1.system.PositionController/statusBatch');

        // Dict Type
        Route::get   ('dict/type/list',            'api.v1.system.DictController/typeList');
        Route::get   ('dict/type/optionselect',    'api.v1.system.DictController/typeOptionSelect');
        Route::get   ('dict/type/detail/:id',      'api.v1.system.DictController/typeDetail');
        Route::post  ('dict/type/create',          'api.v1.system.DictController/typeCreate');
        Route::put   ('dict/type/update/:id',      'api.v1.system.DictController/typeUpdate');
        Route::delete('dict/type/delete',          'api.v1.system.DictController/typeDelete');
        Route::patch ('dict/type/status/batch',    'api.v1.system.DictController/typeStatusBatch');

        // Dict Data
        Route::get   ('dict/data/list',            'api.v1.system.DictController/dataList');
        Route::get   ('dict/data/detail/:id',      'api.v1.system.DictController/dataDetail');
        Route::post  ('dict/data/create',          'api.v1.system.DictController/dataCreate');
        Route::put   ('dict/data/update/:id',      'api.v1.system.DictController/dataUpdate');
        Route::delete('dict/data/delete',          'api.v1.system.DictController/dataDelete');
        Route::patch ('dict/data/status/batch',    'api.v1.system.DictController/dataStatusBatch');
        Route::get   ('dict/data/info/:dict_type', 'api.v1.system.DictController/dataInfo');

        // Params（系统参数配置，info 公开无需 token）
        Route::get   ('param/info',                'api.v1.system.ParamController/info');
        Route::get   ('param/list',                'api.v1.system.ParamController/list');
        Route::get   ('param/detail/:id',          'api.v1.system.ParamController/detail');
        Route::post  ('param/create',              'api.v1.system.ParamController/create');
        Route::put   ('param/update/:id',          'api.v1.system.ParamController/update');
        Route::delete('param/delete',              'api.v1.system.ParamController/delete');
        Route::patch ('param/status/batch',        'api.v1.system.ParamController/statusBatch');

        // Notice
        Route::get   ('notice/panel',         'api.v1.system.NoticeController/panel');
        Route::get   ('notice/unread-count',  'api.v1.system.NoticeController/unreadCount');
        Route::get   ('notice/list',          'api.v1.system.NoticeController/list');
        Route::get   ('notice/available',     'api.v1.system.NoticeController/available');
        Route::get   ('notice/detail/:id',    'api.v1.system.NoticeController/detail');
        Route::post  ('notice/create',        'api.v1.system.NoticeController/create');
        Route::put   ('notice/update/:id',    'api.v1.system.NoticeController/update');
        Route::delete('notice/delete',        'api.v1.system.NoticeController/delete');
        Route::patch ('notice/status/batch',  'api.v1.system.NoticeController/statusBatch');
        Route::post  ('notice/read/:id',      'api.v1.system.NoticeController/read');
        Route::post  ('notice/read-all',      'api.v1.system.NoticeController/readAll');
        Route::post  ('notice/export',        'api.v1.system.NoticeController/export');

        // Log - Operation
        Route::get   ('log/operation/list',        'api.v1.system.LogController/operationList');
        Route::get   ('log/operation/detail/:id',  'api.v1.system.LogController/operationDetail');
        Route::delete('log/operation/delete',      'api.v1.system.LogController/operationDelete');

        // Log - Login
        Route::get   ('log/login/list',            'api.v1.system.LogController/loginList');
        Route::get   ('log/login/detail/:id',      'api.v1.system.LogController/loginDetail');
        Route::delete('log/login/delete',          'api.v1.system.LogController/loginDelete');
    });

    // Menu（lite 版合并到 system 组下，沿用 platform 的路由路径以兼容前端契约）
    Route::group('platform', function () {
        Route::get   ('menu/tree',            'api.v1.system.MenuController/tree');
        Route::post  ('menu/list',            'api.v1.system.MenuController/list');
        Route::get   ('menu/detail/:id',      'api.v1.system.MenuController/detail');
        Route::post  ('menu/create',          'api.v1.system.MenuController/create');
        Route::put   ('menu/update/:id',      'api.v1.system.MenuController/update');
        Route::delete('menu/delete',          'api.v1.system.MenuController/delete');
        Route::patch ('menu/status/batch',    'api.v1.system.MenuController/statusBatch');
    });

    // Common（通用接口：文件上传等）
    Route::group('common', function () {
        Route::post('file/upload',  'api.v1.common.FileController/upload');
    });

    // Example（案例管理 Demo）
    Route::group('example', function () {
        Route::get   ('demo/list',               'api.v1.example.DemoController/list');
        Route::get   ('demo/detail/:id',         'api.v1.example.DemoController/detail');
        Route::post  ('demo/create',             'api.v1.example.DemoController/create');
        Route::put   ('demo/update/:id',         'api.v1.example.DemoController/update');
        Route::delete('demo/delete',             'api.v1.example.DemoController/delete');
        Route::patch ('demo/available/setting',  'api.v1.example.DemoController/statusBatch');
        Route::post  ('demo/export',             'api.v1.example.DemoController/export');
        Route::post  ('demo/import',             'api.v1.example.DemoController/import');
        Route::post  ('demo/download/template',  'api.v1.example.DemoController/downloadTemplate');
    });
});

// 健康检查
Route::get('/', function () {
    return json(['name' => 'ThinkForge Lite API', 'version' => '1.0.0', 'ts' => time()]);
});
