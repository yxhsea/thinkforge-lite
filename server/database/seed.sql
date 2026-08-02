-- ============================================================================
-- ThinkForge Lite - 初始数据 (Seed)
-- ============================================================================
-- 版本: 1.0.0
-- 生成时间: 2026-07-20
-- 依赖: 先执行 schema.sql 创建表结构
--
-- 包含数据:
--   1. 角色: 1 条 (超级管理员)
--   2. 用户: 5 条 (super/admin/user/product/hr)
--   3. 用户-角色关联
--   4. 菜单: 57 条 (5 基础 + 40 扩展 + 12 案例)
--   5. 角色-菜单关联
--   6. 业务数据: 部门(13) / 岗位(6) / 通知(6) / Demo 案例(6)
--
-- 默认账号:
--   用户名: super
--   密码:   admin123
--
-- 使用方式:
--   mysql -uroot -p thinkforge_lite < seed.sql
-- ============================================================================

USE `thinkforge_lite`;


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

LOCK TABLES `tf_sys_role` WRITE;
/*!40000 ALTER TABLE `tf_sys_role` DISABLE KEYS */;
INSERT INTO `tf_sys_role` VALUES ('超级管理员','super_admin',0,0,'系统内置超级管理员，拥有全部权限',4,1,'role-00000000-0000-0000-0000-000000000001',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL,1,NULL,NULL,NULL);
/*!40000 ALTER TABLE `tf_sys_role` ENABLE KEYS */;
UNLOCK TABLES;

LOCK TABLES `tf_sys_user` WRITE;
/*!40000 ALTER TABLE `tf_sys_user` DISABLE KEYS */;
INSERT INTO `tf_sys_user` VALUES ('super','$2y$10$O8BskwbmHFpDsS3C7OQ9WeFepO41svbvQaRlGxTiHc9KVXjxYFCqy','超级管理员',NULL,NULL,'2',NULL,1,'2026-07-19 23:56:06',NULL,NULL,NULL,NULL,0,'系统内置超级管理员',1,1,'user-00000000-0000-0000-0000-000000000001',0,'2026-07-19 12:39:38','2026-07-19 23:56:07',NULL,1,NULL,NULL,NULL);
INSERT INTO `tf_sys_user` VALUES ('admin','$pbkdf2-sha256$600000$XX20aO1v73xS0JnoewXNtw==$PEaVHV1N5L7PfYQw2lCAQOc4hAEyCiwsGR48/jgVBjU=','管理员','13800138001','admin@example.com','0','https://service.fastapiadmin.com/api/v1/static/image/avatar.png',1,NULL,NULL,NULL,NULL,NULL,0,'技术部门管理员',2,2,'c53a7a46-c1e9-43e5-8355-38c0481c14bd',0,'2026-06-21 17:56:34','2026-06-21 17:56:34',NULL,1,1,NULL,NULL);
INSERT INTO `tf_sys_user` VALUES ('user','$pbkdf2-sha256$600000$XX20aO1v73xS0JnoewXNtw==$PEaVHV1N5L7PfYQw2lCAQOc4hAEyCiwsGR48/jgVBjU=','普通用户','13800138002','user@example.com','0','https://service.fastapiadmin.com/api/v1/static/image/avatar.png',0,NULL,NULL,NULL,NULL,NULL,0,'后端开发工程师',3,3,'c4d4640d-58a2-4f21-b4f3-a15bf04cf688',0,'2026-06-21 17:56:34','2026-06-21 17:56:34',NULL,1,1,NULL,NULL);
INSERT INTO `tf_sys_user` VALUES ('product','$pbkdf2-sha256$600000$XX20aO1v73xS0JnoewXNtw==$PEaVHV1N5L7PfYQw2lCAQOc4hAEyCiwsGR48/jgVBjU=','产品经理','13800138003','product@example.com','1','https://service.fastapiadmin.com/api/v1/static/image/avatar.png',0,NULL,NULL,NULL,NULL,NULL,0,'产品经理',5,4,'7616326e-6e91-4fe2-a48f-defdf3fbc2e5',0,'2026-06-21 17:56:34','2026-06-21 17:56:34',NULL,1,1,NULL,NULL);
INSERT INTO `tf_sys_user` VALUES ('hr','$pbkdf2-sha256$600000$XX20aO1v73xS0JnoewXNtw==$PEaVHV1N5L7PfYQw2lCAQOc4hAEyCiwsGR48/jgVBjU=','HR专员','13800138004','hr@example.com','1','https://service.fastapiadmin.com/api/v1/static/image/avatar.png',0,NULL,NULL,NULL,NULL,NULL,0,'人力资源专员',6,5,'22bc2888-46a9-46a8-a526-ac7a0f78032c',0,'2026-06-21 17:56:34','2026-06-21 17:56:34',NULL,1,1,NULL,NULL);
/*!40000 ALTER TABLE `tf_sys_user` ENABLE KEYS */;
UNLOCK TABLES;




/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

LOCK TABLES `tf_sys_role_menus` WRITE;
/*!40000 ALTER TABLE `tf_sys_role_menus` DISABLE KEYS */;
INSERT INTO `tf_sys_role_menus` VALUES (1,1);
INSERT INTO `tf_sys_role_menus` VALUES (1,2);
INSERT INTO `tf_sys_role_menus` VALUES (1,3);
INSERT INTO `tf_sys_role_menus` VALUES (1,4);
INSERT INTO `tf_sys_role_menus` VALUES (1,5);
INSERT INTO `tf_sys_role_menus` VALUES (1,10);
INSERT INTO `tf_sys_role_menus` VALUES (1,11);
INSERT INTO `tf_sys_role_menus` VALUES (1,12);
INSERT INTO `tf_sys_role_menus` VALUES (1,13);
INSERT INTO `tf_sys_role_menus` VALUES (1,14);
INSERT INTO `tf_sys_role_menus` VALUES (1,15);
INSERT INTO `tf_sys_role_menus` VALUES (1,20);
INSERT INTO `tf_sys_role_menus` VALUES (1,21);
INSERT INTO `tf_sys_role_menus` VALUES (1,22);
INSERT INTO `tf_sys_role_menus` VALUES (1,23);
INSERT INTO `tf_sys_role_menus` VALUES (1,24);
INSERT INTO `tf_sys_role_menus` VALUES (1,25);
INSERT INTO `tf_sys_role_menus` VALUES (1,30);
INSERT INTO `tf_sys_role_menus` VALUES (1,31);
INSERT INTO `tf_sys_role_menus` VALUES (1,32);
INSERT INTO `tf_sys_role_menus` VALUES (1,33);
INSERT INTO `tf_sys_role_menus` VALUES (1,34);
INSERT INTO `tf_sys_role_menus` VALUES (1,35);
INSERT INTO `tf_sys_role_menus` VALUES (1,36);
INSERT INTO `tf_sys_role_menus` VALUES (1,37);
INSERT INTO `tf_sys_role_menus` VALUES (1,38);
INSERT INTO `tf_sys_role_menus` VALUES (1,39);
INSERT INTO `tf_sys_role_menus` VALUES (1,40);
INSERT INTO `tf_sys_role_menus` VALUES (1,50);
INSERT INTO `tf_sys_role_menus` VALUES (1,51);
INSERT INTO `tf_sys_role_menus` VALUES (1,52);
INSERT INTO `tf_sys_role_menus` VALUES (1,53);
INSERT INTO `tf_sys_role_menus` VALUES (1,54);
INSERT INTO `tf_sys_role_menus` VALUES (1,55);
INSERT INTO `tf_sys_role_menus` VALUES (1,60);
INSERT INTO `tf_sys_role_menus` VALUES (1,61);
INSERT INTO `tf_sys_role_menus` VALUES (1,62);
INSERT INTO `tf_sys_role_menus` VALUES (1,63);
INSERT INTO `tf_sys_role_menus` VALUES (1,64);
INSERT INTO `tf_sys_role_menus` VALUES (1,65);
INSERT INTO `tf_sys_role_menus` VALUES (1,70);
INSERT INTO `tf_sys_role_menus` VALUES (1,71);
INSERT INTO `tf_sys_role_menus` VALUES (1,72);
INSERT INTO `tf_sys_role_menus` VALUES (1,73);
INSERT INTO `tf_sys_role_menus` VALUES (1,100);
INSERT INTO `tf_sys_role_menus` VALUES (1,101);
INSERT INTO `tf_sys_role_menus` VALUES (1,102);
INSERT INTO `tf_sys_role_menus` VALUES (1,111);
INSERT INTO `tf_sys_role_menus` VALUES (1,112);
INSERT INTO `tf_sys_role_menus` VALUES (1,113);
INSERT INTO `tf_sys_role_menus` VALUES (1,114);
INSERT INTO `tf_sys_role_menus` VALUES (1,115);
INSERT INTO `tf_sys_role_menus` VALUES (1,116);
INSERT INTO `tf_sys_role_menus` VALUES (1,117);
INSERT INTO `tf_sys_role_menus` VALUES (1,118);
INSERT INTO `tf_sys_role_menus` VALUES (1,119);
INSERT INTO `tf_sys_role_menus` VALUES (1,120);
INSERT INTO `tf_sys_role_menus` VALUES (1,121);
INSERT INTO `tf_sys_role_menus` VALUES (1,122);
INSERT INTO `tf_sys_role_menus` VALUES (1,123);
INSERT INTO `tf_sys_role_menus` VALUES (1,124);
INSERT INTO `tf_sys_role_menus` VALUES (1,125);
INSERT INTO `tf_sys_role_menus` VALUES (1,126);
INSERT INTO `tf_sys_role_menus` VALUES (1,127);
INSERT INTO `tf_sys_role_menus` VALUES (1,128);
INSERT INTO `tf_sys_role_menus` VALUES (1,130);
INSERT INTO `tf_sys_role_menus` VALUES (1,131);
INSERT INTO `tf_sys_role_menus` VALUES (1,132);
INSERT INTO `tf_sys_role_menus` VALUES (1,133);
INSERT INTO `tf_sys_role_menus` VALUES (1,134);
INSERT INTO `tf_sys_role_menus` VALUES (1,135);
INSERT INTO `tf_sys_role_menus` VALUES (1,136);
INSERT INTO `tf_sys_role_menus` VALUES (1,137);
INSERT INTO `tf_sys_role_menus` VALUES (1,140);
INSERT INTO `tf_sys_role_menus` VALUES (1,141);
INSERT INTO `tf_sys_role_menus` VALUES (1,142);
INSERT INTO `tf_sys_role_menus` VALUES (1,143);
INSERT INTO `tf_sys_role_menus` VALUES (1,144);
INSERT INTO `tf_sys_role_menus` VALUES (1,145);
/*!40000 ALTER TABLE `tf_sys_role_menus` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;




/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

LOCK TABLES `tf_platform_menu` WRITE;
/*!40000 ALTER TABLE `tf_platform_menu` DISABLE KEYS */;
INSERT INTO `tf_platform_menu` VALUES ('首页',2,1,'module_dashboard:home:view','ri:home-line','Home','/home','/module_dashboard/home/index',NULL,0,1,0,'首页',NULL,1,NULL,0,0,NULL,0,NULL,0,NULL,NULL,1,'menu-00000000-0000-0000-0000-000000000001',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('系统管理',1,2,NULL,'ri:settings-3-line','System','/system',NULL,'/system/user',0,1,1,'系统管理',NULL,0,NULL,0,0,NULL,0,NULL,0,NULL,NULL,2,'menu-00000000-0000-0000-0000-000000000002',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('用户管理',2,6,'module_system:user:query','ri:user-line','User','user','/module_system/user/index',NULL,0,1,0,'用户管理',NULL,0,NULL,0,0,NULL,0,NULL,0,NULL,2,3,'menu-00000000-0000-0000-0000-000000000003',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('角色管理',2,5,'module_system:role:query','ri:admin-line','Role','role','/module_system/role/index',NULL,0,1,0,'角色管理',NULL,0,NULL,0,0,NULL,0,NULL,0,NULL,2,4,'menu-00000000-0000-0000-0000-000000000004',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('菜单管理',2,1,'module_platform:menu:query','ri:menu-line','Menu','menu','/module_platform/menu/index',NULL,0,1,0,'菜单管理',NULL,0,NULL,0,0,NULL,0,NULL,0,NULL,2,5,'menu-00000000-0000-0000-0000-000000000005',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('部门管理',2,3,'module_system:dept:query','ri:node-tree','Dept','dept','module_system/dept/index',NULL,0,1,0,'部门管理',NULL,0,NULL,0,0,NULL,0,NULL,0,'初始化数据',2,10,'menu-00000000-0000-0000-0000-000000000010',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('新增',3,1,'module_system:dept:create',NULL,NULL,NULL,NULL,NULL,0,1,0,'新增',NULL,0,NULL,0,0,NULL,0,NULL,0,'初始化数据',10,11,'menu-00000000-0000-0000-0000-000000000011',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('编辑',3,2,'module_system:dept:update',NULL,NULL,NULL,NULL,NULL,0,1,0,'编辑',NULL,0,NULL,0,0,NULL,0,NULL,0,'初始化数据',10,12,'menu-00000000-0000-0000-0000-000000000012',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('删除',3,3,'module_system:dept:delete',NULL,NULL,NULL,NULL,NULL,0,1,0,'删除',NULL,0,NULL,0,0,NULL,0,NULL,0,'初始化数据',10,13,'menu-00000000-0000-0000-0000-000000000013',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('状态变更',3,4,'module_system:dept:patch',NULL,NULL,NULL,NULL,NULL,0,1,0,'状态变更',NULL,0,NULL,0,0,NULL,0,NULL,0,'初始化数据',10,14,'menu-00000000-0000-0000-0000-000000000014',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('详情',3,5,'module_system:dept:detail',NULL,NULL,NULL,NULL,NULL,0,1,0,'详情',NULL,0,NULL,0,0,NULL,0,NULL,0,'初始化数据',10,15,'menu-00000000-0000-0000-0000-000000000015',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('岗位管理',2,4,'module_system:position:query','ri:map-pin-line','Position','position','module_system/position/index',NULL,0,1,0,'岗位管理',NULL,0,NULL,0,0,NULL,0,NULL,0,'初始化数据',2,20,'menu-00000000-0000-0000-0000-000000000020',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('新增',3,1,'module_system:position:create',NULL,NULL,NULL,NULL,NULL,0,1,0,'新增',NULL,0,NULL,0,0,NULL,0,NULL,0,'初始化数据',20,21,'menu-00000000-0000-0000-0000-000000000021',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('编辑',3,2,'module_system:position:update',NULL,NULL,NULL,NULL,NULL,0,1,0,'编辑',NULL,0,NULL,0,0,NULL,0,NULL,0,'初始化数据',20,22,'menu-00000000-0000-0000-0000-000000000022',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('删除',3,3,'module_system:position:delete',NULL,NULL,NULL,NULL,NULL,0,1,0,'删除',NULL,0,NULL,0,0,NULL,0,NULL,0,'初始化数据',20,23,'menu-00000000-0000-0000-0000-000000000023',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('状态变更',3,4,'module_system:position:patch',NULL,NULL,NULL,NULL,NULL,0,1,0,'状态变更',NULL,0,NULL,0,0,NULL,0,NULL,0,'初始化数据',20,24,'menu-00000000-0000-0000-0000-000000000024',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('详情',3,6,'module_system:position:detail',NULL,NULL,NULL,NULL,NULL,0,1,0,'详情',NULL,0,NULL,0,0,NULL,0,NULL,0,'初始化数据',20,25,'menu-00000000-0000-0000-0000-000000000025',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('Dict',2,1,'module_system:dict_type:query','ri:book-2-line','Dict','dict','module_system/dict/index',NULL,0,1,0,'字典管理',NULL,0,NULL,0,0,NULL,0,NULL,0,'初始化数据',2,30,'menu-00000000-0000-0000-0000-000000000030',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('新增',3,1,'module_system:dict_type:create',NULL,NULL,NULL,NULL,NULL,0,1,0,'新增',NULL,0,NULL,0,0,NULL,0,NULL,0,'初始化数据',30,31,'menu-00000000-0000-0000-0000-000000000031',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('编辑',3,2,'module_system:dict_type:update',NULL,NULL,NULL,NULL,NULL,0,1,0,'编辑',NULL,0,NULL,0,0,NULL,0,NULL,0,'初始化数据',30,32,'menu-00000000-0000-0000-0000-000000000032',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('删除',3,3,'module_system:dict_type:delete',NULL,NULL,NULL,NULL,NULL,0,1,0,'删除',NULL,0,NULL,0,0,NULL,0,NULL,0,'初始化数据',30,33,'menu-00000000-0000-0000-0000-000000000033',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('状态变更',3,4,'module_system:dict_type:patch',NULL,NULL,NULL,NULL,NULL,0,1,0,'状态变更',NULL,0,NULL,0,0,NULL,0,NULL,0,'初始化数据',30,34,'menu-00000000-0000-0000-0000-000000000034',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('详情',3,5,'module_system:dict_type:detail',NULL,NULL,NULL,NULL,NULL,0,1,0,'详情',NULL,0,NULL,0,0,NULL,0,NULL,0,'初始化数据',30,35,'menu-00000000-0000-0000-0000-000000000035',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('数据新增',3,6,'module_system:dict_data:create',NULL,NULL,NULL,NULL,NULL,0,1,0,'数据新增',NULL,0,NULL,0,0,NULL,0,NULL,0,'初始化数据',30,36,'menu-00000000-0000-0000-0000-000000000036',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('数据编辑',3,7,'module_system:dict_data:update',NULL,NULL,NULL,NULL,NULL,0,1,0,'数据编辑',NULL,0,NULL,0,0,NULL,0,NULL,0,'初始化数据',30,37,'menu-00000000-0000-0000-0000-000000000037',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('数据删除',3,8,'module_system:dict_data:delete',NULL,NULL,NULL,NULL,NULL,0,1,0,'数据删除',NULL,0,NULL,0,0,NULL,0,NULL,0,'初始化数据',30,38,'menu-00000000-0000-0000-0000-000000000038',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('数据状态',3,9,'module_system:dict_data:patch',NULL,NULL,NULL,NULL,NULL,0,1,0,'数据状态',NULL,0,NULL,0,0,NULL,0,NULL,0,'初始化数据',30,39,'menu-00000000-0000-0000-0000-000000000039',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('数据详情',3,10,'module_system:dict_data:detail',NULL,NULL,NULL,NULL,NULL,0,1,0,'数据详情',NULL,0,NULL,0,0,NULL,0,NULL,0,'初始化数据',30,40,'menu-00000000-0000-0000-0000-000000000040',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('Params',2,2,'module_system:param:query','ri:settings-3-line','Params','param','module_system/params/index',NULL,0,1,0,'参数管理',NULL,0,NULL,0,0,NULL,0,NULL,0,'初始化数据',2,50,'menu-00000000-0000-0000-0000-000000000050',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('新增',3,1,'module_system:param:create',NULL,NULL,NULL,NULL,NULL,0,1,0,'新增',NULL,0,NULL,0,0,NULL,0,NULL,0,'初始化数据',50,51,'menu-00000000-0000-0000-0000-000000000051',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('编辑',3,2,'module_system:param:update',NULL,NULL,NULL,NULL,NULL,0,1,0,'编辑',NULL,0,NULL,0,0,NULL,0,NULL,0,'初始化数据',50,52,'menu-00000000-0000-0000-0000-000000000052',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('删除',3,3,'module_system:param:delete',NULL,NULL,NULL,NULL,NULL,0,1,0,'删除',NULL,0,NULL,0,0,NULL,0,NULL,0,'初始化数据',50,53,'menu-00000000-0000-0000-0000-000000000053',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('状态变更',3,4,'module_system:param:patch',NULL,NULL,NULL,NULL,NULL,0,1,0,'状态变更',NULL,0,NULL,0,0,NULL,0,NULL,0,'初始化数据',50,54,'menu-00000000-0000-0000-0000-000000000054',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('详情',3,5,'module_system:param:detail',NULL,NULL,NULL,NULL,NULL,0,1,0,'详情',NULL,0,NULL,0,0,NULL,0,NULL,0,'初始化数据',50,55,'menu-00000000-0000-0000-0000-000000000055',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('公告管理',2,8,'module_system:notice:query','ri:notification-3-line','Notice','notice','module_system/notice/index',NULL,0,1,0,'公告管理',NULL,0,NULL,0,0,NULL,0,NULL,0,'初始化数据',2,60,'menu-00000000-0000-0000-0000-000000000060',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('新增',3,1,'module_system:notice:create',NULL,NULL,NULL,NULL,NULL,0,1,0,'新增',NULL,0,NULL,0,0,NULL,0,NULL,0,'初始化数据',60,61,'menu-00000000-0000-0000-0000-000000000061',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('编辑',3,2,'module_system:notice:update',NULL,NULL,NULL,NULL,NULL,0,1,0,'编辑',NULL,0,NULL,0,0,NULL,0,NULL,0,'初始化数据',60,62,'menu-00000000-0000-0000-0000-000000000062',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('删除',3,3,'module_system:notice:delete',NULL,NULL,NULL,NULL,NULL,0,1,0,'删除',NULL,0,NULL,0,0,NULL,0,NULL,0,'初始化数据',60,63,'menu-00000000-0000-0000-0000-000000000063',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('状态变更',3,4,'module_system:notice:patch',NULL,NULL,NULL,NULL,NULL,0,1,0,'状态变更',NULL,0,NULL,0,0,NULL,0,NULL,0,'初始化数据',60,64,'menu-00000000-0000-0000-0000-000000000064',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('详情',3,5,'module_system:notice:detail',NULL,NULL,NULL,NULL,NULL,0,1,0,'详情',NULL,0,NULL,0,0,NULL,0,NULL,0,'初始化数据',60,65,'menu-00000000-0000-0000-0000-000000000065',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('日志管理',2,7,'module_system:log:query','ri:focus-3-line','Log','log','module_system/log/index',NULL,0,1,0,'日志管理',NULL,0,NULL,0,0,NULL,0,NULL,0,'初始化数据',2,70,'menu-00000000-0000-0000-0000-000000000070',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('删除',3,1,'module_system:log:delete',NULL,NULL,NULL,NULL,NULL,0,1,0,'删除',NULL,0,NULL,0,0,NULL,0,NULL,0,'初始化数据',70,71,'menu-00000000-0000-0000-0000-000000000071',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('详情',3,2,'module_system:log:detail',NULL,NULL,NULL,NULL,NULL,0,1,0,'详情',NULL,0,NULL,0,0,NULL,0,NULL,0,'初始化数据',70,72,'menu-00000000-0000-0000-0000-000000000072',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('登录日志删除',3,3,'module_system:login_log:delete',NULL,NULL,NULL,NULL,NULL,0,1,0,'登录日志删除',NULL,0,NULL,0,0,NULL,0,NULL,0,'初始化数据',70,73,'menu-00000000-0000-0000-0000-000000000073',0,'2026-07-19 12:39:38','2026-07-19 12:39:38',NULL);
INSERT INTO `tf_platform_menu` VALUES ('案例管理',1,9,NULL,'ri:menu-line','Example','/example',NULL,'/example/demo-center',0,1,1,'案例管理',NULL,0,NULL,0,0,NULL,0,NULL,0,NULL,NULL,100,'menu-tfl-100-0000-0000-000000000100',0,'2026-07-19 23:32:02','2026-07-19 23:32:02',NULL);
INSERT INTO `tf_platform_menu` VALUES ('示例中心',1,1,NULL,'ri:apps-line','DemoCenter','demo-center',NULL,'/example/demo-center/demo',0,1,1,'示例中心',NULL,0,NULL,0,0,NULL,0,NULL,0,NULL,100,101,'menu-tfl-101-0000-0000-000000000101',0,'2026-07-19 23:32:02','2026-07-19 23:32:02',NULL);
INSERT INTO `tf_platform_menu` VALUES ('demo示例',2,1,'module_example:demo:query','ri:flask-line','Demo','demo','module_example/demo/index',NULL,0,1,0,'demo示例',NULL,0,NULL,0,0,NULL,0,NULL,0,NULL,101,102,'menu-tfl-102-0000-0000-000000000102',0,'2026-07-19 23:32:02','2026-07-19 23:32:02',NULL);
INSERT INTO `tf_platform_menu` VALUES ('查询',3,9,'module_example:demo:query',NULL,NULL,NULL,NULL,NULL,0,1,0,'查询',NULL,0,NULL,0,0,NULL,0,NULL,0,NULL,102,111,'menu-tfl-111-0000-0000-000000000111',0,'2026-07-19 23:32:02','2026-07-19 23:32:02',NULL);
INSERT INTO `tf_platform_menu` VALUES ('新增',3,1,'module_example:demo:create',NULL,NULL,NULL,NULL,NULL,0,1,0,'新增',NULL,0,NULL,0,0,NULL,0,NULL,0,NULL,102,112,'menu-tfl-112-0000-0000-000000000112',0,'2026-07-19 23:32:02','2026-07-19 23:32:02',NULL);
INSERT INTO `tf_platform_menu` VALUES ('编辑',3,2,'module_example:demo:update',NULL,NULL,NULL,NULL,NULL,0,1,0,'编辑',NULL,0,NULL,0,0,NULL,0,NULL,0,NULL,102,113,'menu-tfl-113-0000-0000-000000000113',0,'2026-07-19 23:32:02','2026-07-19 23:32:02',NULL);
INSERT INTO `tf_platform_menu` VALUES ('删除',3,3,'module_example:demo:delete',NULL,NULL,NULL,NULL,NULL,0,1,0,'删除',NULL,0,NULL,0,0,NULL,0,NULL,0,NULL,102,114,'menu-tfl-114-0000-0000-000000000114',0,'2026-07-19 23:32:02','2026-07-19 23:32:02',NULL);
INSERT INTO `tf_platform_menu` VALUES ('状态变更',3,4,'module_example:demo:patch',NULL,NULL,NULL,NULL,NULL,0,1,0,'状态变更',NULL,0,NULL,0,0,NULL,0,NULL,0,NULL,102,115,'menu-tfl-115-0000-0000-000000000115',0,'2026-07-19 23:32:02','2026-07-19 23:32:02',NULL);
INSERT INTO `tf_platform_menu` VALUES ('导出',3,5,'module_example:demo:export',NULL,NULL,NULL,NULL,NULL,0,1,0,'导出',NULL,0,NULL,0,0,NULL,0,NULL,0,NULL,102,116,'menu-tfl-116-0000-0000-000000000116',0,'2026-07-19 23:32:02','2026-07-19 23:32:02',NULL);
INSERT INTO `tf_platform_menu` VALUES ('导入',3,6,'module_example:demo:import',NULL,NULL,NULL,NULL,NULL,0,1,0,'导入',NULL,0,NULL,0,0,NULL,0,NULL,0,NULL,102,117,'menu-tfl-117-0000-0000-000000000117',0,'2026-07-19 23:32:02','2026-07-19 23:32:02',NULL);
INSERT INTO `tf_platform_menu` VALUES ('下载导入模板',3,7,'module_example:demo:download',NULL,NULL,NULL,NULL,NULL,0,1,0,'下载导入模板',NULL,0,NULL,0,0,NULL,0,NULL,0,NULL,102,118,'menu-tfl-118-0000-0000-000000000118',0,'2026-07-19 23:32:02','2026-07-19 23:32:02',NULL);
INSERT INTO `tf_platform_menu` VALUES ('详情',3,8,'module_example:demo:detail',NULL,NULL,NULL,NULL,NULL,0,1,0,'详情',NULL,0,NULL,0,0,NULL,0,NULL,0,NULL,102,119,'menu-tfl-119-0000-0000-000000000119',0,'2026-07-19 23:32:02','2026-07-19 23:32:02',NULL);
INSERT INTO `tf_platform_menu` VALUES ('查询',3,9,'module_system:user:query',NULL,NULL,NULL,NULL,NULL,0,1,0,'查询',NULL,0,NULL,0,0,NULL,0,NULL,0,NULL,3,120,'menu-tfl-120-0000-0000-000000000120',0,'2026-07-19 23:42:59','2026-07-19 23:42:59',NULL);
INSERT INTO `tf_platform_menu` VALUES ('新增',3,1,'module_system:user:create',NULL,NULL,NULL,NULL,NULL,0,1,0,'新增',NULL,0,NULL,0,0,NULL,0,NULL,0,NULL,3,121,'menu-tfl-121-0000-0000-000000000121',0,'2026-07-19 23:42:59','2026-07-19 23:42:59',NULL);
INSERT INTO `tf_platform_menu` VALUES ('编辑',3,2,'module_system:user:update',NULL,NULL,NULL,NULL,NULL,0,1,0,'编辑',NULL,0,NULL,0,0,NULL,0,NULL,0,NULL,3,122,'menu-tfl-122-0000-0000-000000000122',0,'2026-07-19 23:42:59','2026-07-19 23:42:59',NULL);
INSERT INTO `tf_platform_menu` VALUES ('删除',3,3,'module_system:user:delete',NULL,NULL,NULL,NULL,NULL,0,1,0,'删除',NULL,0,NULL,0,0,NULL,0,NULL,0,NULL,3,123,'menu-tfl-123-0000-0000-000000000123',0,'2026-07-19 23:42:59','2026-07-19 23:42:59',NULL);
INSERT INTO `tf_platform_menu` VALUES ('状态变更',3,4,'module_system:user:patch',NULL,NULL,NULL,NULL,NULL,0,1,0,'状态变更',NULL,0,NULL,0,0,NULL,0,NULL,0,NULL,3,124,'menu-tfl-124-0000-0000-000000000124',0,'2026-07-19 23:42:59','2026-07-19 23:42:59',NULL);
INSERT INTO `tf_platform_menu` VALUES ('导出',3,5,'module_system:user:export',NULL,NULL,NULL,NULL,NULL,0,1,0,'导出',NULL,0,NULL,0,0,NULL,0,NULL,0,NULL,3,125,'menu-tfl-125-0000-0000-000000000125',0,'2026-07-19 23:42:59','2026-07-19 23:42:59',NULL);
INSERT INTO `tf_platform_menu` VALUES ('导入',3,6,'module_system:user:import',NULL,NULL,NULL,NULL,NULL,0,1,0,'导入',NULL,0,NULL,0,0,NULL,0,NULL,0,NULL,3,126,'menu-tfl-126-0000-0000-000000000126',0,'2026-07-19 23:42:59','2026-07-19 23:42:59',NULL);
INSERT INTO `tf_platform_menu` VALUES ('下载导入模板',3,7,'module_system:user:download',NULL,NULL,NULL,NULL,NULL,0,1,0,'下载导入模板',NULL,0,NULL,0,0,NULL,0,NULL,0,NULL,3,127,'menu-tfl-127-0000-0000-000000000127',0,'2026-07-19 23:42:59','2026-07-19 23:42:59',NULL);
INSERT INTO `tf_platform_menu` VALUES ('详情',3,8,'module_system:user:detail',NULL,NULL,NULL,NULL,NULL,0,1,0,'详情',NULL,0,NULL,0,0,NULL,0,NULL,0,NULL,3,128,'menu-tfl-128-0000-0000-000000000128',0,'2026-07-19 23:42:59','2026-07-19 23:42:59',NULL);
INSERT INTO `tf_platform_menu` VALUES ('查询',3,9,'module_system:role:query',NULL,NULL,NULL,NULL,NULL,0,1,0,'查询',NULL,0,NULL,0,0,NULL,0,NULL,0,NULL,4,130,'menu-tfl-130-0000-0000-000000000130',0,'2026-07-19 23:42:59','2026-07-19 23:42:59',NULL);
INSERT INTO `tf_platform_menu` VALUES ('新增',3,1,'module_system:role:create',NULL,NULL,NULL,NULL,NULL,0,1,0,'新增',NULL,0,NULL,0,0,NULL,0,NULL,0,NULL,4,131,'menu-tfl-131-0000-0000-000000000131',0,'2026-07-19 23:42:59','2026-07-19 23:42:59',NULL);
INSERT INTO `tf_platform_menu` VALUES ('编辑',3,2,'module_system:role:update',NULL,NULL,NULL,NULL,NULL,0,1,0,'编辑',NULL,0,NULL,0,0,NULL,0,NULL,0,NULL,4,132,'menu-tfl-132-0000-0000-000000000132',0,'2026-07-19 23:42:59','2026-07-19 23:42:59',NULL);
INSERT INTO `tf_platform_menu` VALUES ('删除',3,3,'module_system:role:delete',NULL,NULL,NULL,NULL,NULL,0,1,0,'删除',NULL,0,NULL,0,0,NULL,0,NULL,0,NULL,4,133,'menu-tfl-133-0000-0000-000000000133',0,'2026-07-19 23:42:59','2026-07-19 23:42:59',NULL);
INSERT INTO `tf_platform_menu` VALUES ('状态变更',3,4,'module_system:role:patch',NULL,NULL,NULL,NULL,NULL,0,1,0,'状态变更',NULL,0,NULL,0,0,NULL,0,NULL,0,NULL,4,134,'menu-tfl-134-0000-0000-000000000134',0,'2026-07-19 23:42:59','2026-07-19 23:42:59',NULL);
INSERT INTO `tf_platform_menu` VALUES ('导出',3,5,'module_system:role:export',NULL,NULL,NULL,NULL,NULL,0,1,0,'导出',NULL,0,NULL,0,0,NULL,0,NULL,0,NULL,4,135,'menu-tfl-135-0000-0000-000000000135',0,'2026-07-19 23:42:59','2026-07-19 23:42:59',NULL);
INSERT INTO `tf_platform_menu` VALUES ('详情',3,6,'module_system:role:detail',NULL,NULL,NULL,NULL,NULL,0,1,0,'详情',NULL,0,NULL,0,0,NULL,0,NULL,0,NULL,4,136,'menu-tfl-136-0000-0000-000000000136',0,'2026-07-19 23:42:59','2026-07-19 23:42:59',NULL);
INSERT INTO `tf_platform_menu` VALUES ('分配权限',3,8,'module_system:role:permission',NULL,NULL,NULL,NULL,NULL,0,1,0,'分配权限',NULL,0,NULL,0,0,NULL,0,NULL,0,NULL,4,137,'menu-tfl-137-0000-0000-000000000137',0,'2026-07-19 23:42:59','2026-07-19 23:42:59',NULL);
INSERT INTO `tf_platform_menu` VALUES ('查询',3,6,'module_platform:menu:query',NULL,NULL,NULL,NULL,NULL,0,1,0,'查询',NULL,0,NULL,0,0,NULL,0,NULL,0,NULL,5,140,'menu-tfl-140-0000-0000-000000000140',0,'2026-07-19 23:45:13','2026-07-19 23:45:13',NULL);
INSERT INTO `tf_platform_menu` VALUES ('新增',3,1,'module_platform:menu:create',NULL,NULL,NULL,NULL,NULL,0,1,0,'新增',NULL,0,NULL,0,0,NULL,0,NULL,0,NULL,5,141,'menu-tfl-141-0000-0000-000000000141',0,'2026-07-19 23:45:13','2026-07-19 23:45:13',NULL);
INSERT INTO `tf_platform_menu` VALUES ('编辑',3,2,'module_platform:menu:update',NULL,NULL,NULL,NULL,NULL,0,1,0,'编辑',NULL,0,NULL,0,0,NULL,0,NULL,0,NULL,5,142,'menu-tfl-142-0000-0000-000000000142',0,'2026-07-19 23:45:13','2026-07-19 23:45:13',NULL);
INSERT INTO `tf_platform_menu` VALUES ('删除',3,3,'module_platform:menu:delete',NULL,NULL,NULL,NULL,NULL,0,1,0,'删除',NULL,0,NULL,0,0,NULL,0,NULL,0,NULL,5,143,'menu-tfl-143-0000-0000-000000000143',0,'2026-07-19 23:45:13','2026-07-19 23:45:13',NULL);
INSERT INTO `tf_platform_menu` VALUES ('状态变更',3,4,'module_platform:menu:patch',NULL,NULL,NULL,NULL,NULL,0,1,0,'状态变更',NULL,0,NULL,0,0,NULL,0,NULL,0,NULL,5,144,'menu-tfl-144-0000-0000-000000000144',0,'2026-07-19 23:45:13','2026-07-19 23:45:13',NULL);
INSERT INTO `tf_platform_menu` VALUES ('详情',3,5,'module_platform:menu:detail',NULL,NULL,NULL,NULL,NULL,0,1,0,'详情',NULL,0,NULL,0,0,NULL,0,NULL,0,NULL,5,145,'menu-tfl-145-0000-0000-000000000145',0,'2026-07-19 23:45:13','2026-07-19 23:45:13',NULL);
/*!40000 ALTER TABLE `tf_platform_menu` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;




/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

LOCK TABLES `tf_sys_dept` WRITE;
/*!40000 ALTER TABLE `tf_sys_dept` DISABLE KEYS */;
INSERT INTO `tf_sys_dept` VALUES ('集团总公司',0,'集团总部',1,'GROUP','张总','13800138000','ceo@example.com',NULL,1,'fc40180e-e077-4c26-883f-1b1084147342',0,'2026-06-21 17:56:34','2026-06-21 17:56:34',NULL,1,NULL,NULL,NULL);
INSERT INTO `tf_sys_dept` VALUES ('星辰研发中心',0,'星辰科技研发部门',1,'STAR_RND',NULL,NULL,NULL,NULL,2,'c8cd61f7-7a3c-4cee-b9c6-77f9d9d7c083',0,'2026-06-21 17:56:34','2026-06-21 17:56:34',NULL,3,NULL,NULL,NULL);
INSERT INTO `tf_sys_dept` VALUES ('星辰市场部',0,'星辰科技市场部门',2,'STAR_MKT',NULL,NULL,NULL,NULL,3,'0bb85c1b-b28d-4b61-9a4f-77941a8ce729',0,'2026-06-21 17:56:34','2026-06-21 17:56:34',NULL,3,NULL,NULL,NULL);
INSERT INTO `tf_sys_dept` VALUES ('创新产品部',0,'创新工坊产品团队',1,'INNO_PROD',NULL,NULL,NULL,NULL,4,'79226bd0-9de2-401c-be99-c817c189970a',0,'2026-06-21 17:56:34','2026-06-21 17:56:34',NULL,4,NULL,NULL,NULL);
INSERT INTO `tf_sys_dept` VALUES ('创新技术部',0,'创新工坊技术团队',2,'INNO_TECH',NULL,NULL,NULL,NULL,5,'e079461c-d54f-4363-8742-31dcce1f64b4',0,'2026-06-21 17:56:34','2026-06-21 17:56:34',NULL,4,NULL,NULL,NULL);
INSERT INTO `tf_sys_dept` VALUES ('技术研发部',0,'负责技术研发',1,'TECH','李工','13800138001','tech@example.com',1,6,'71f5efd2-5a0d-45a7-b479-688f5681113e',0,'2026-06-21 17:56:34','2026-06-21 17:56:34',NULL,1,NULL,NULL,NULL);
INSERT INTO `tf_sys_dept` VALUES ('产品运营部',0,'产品与运营',2,'PRODUCT','赵经理','13800138004','product@example.com',1,7,'19318bca-df88-47ca-beee-ef94f0b65049',0,'2026-06-21 17:56:34','2026-06-21 17:56:34',NULL,1,NULL,NULL,NULL);
INSERT INTO `tf_sys_dept` VALUES ('人力资源部',0,'人事管理',3,'HR','刘经理','13800138005','hr@example.com',1,8,'fdfc5a9a-8770-47b2-a8d0-2b14c8d5aff5',0,'2026-06-21 17:56:34','2026-06-21 17:56:34',NULL,1,NULL,NULL,NULL);
INSERT INTO `tf_sys_dept` VALUES ('前端组',0,NULL,1,'STAR_FE',NULL,NULL,NULL,2,9,'36f9dda2-13ca-413e-b555-982df431320d',0,'2026-06-21 17:56:34','2026-06-21 17:56:34',NULL,3,NULL,NULL,NULL);
INSERT INTO `tf_sys_dept` VALUES ('后端组',0,NULL,2,'STAR_BE',NULL,NULL,NULL,2,10,'a831346e-9f1b-4cb1-b163-15a3d897303b',0,'2026-06-21 17:56:34','2026-06-21 17:56:34',NULL,3,NULL,NULL,NULL);
INSERT INTO `tf_sys_dept` VALUES ('测试组',0,NULL,3,'STAR_QA',NULL,NULL,NULL,2,11,'22c62b0e-049a-41f4-b9c3-46d55ca8b0f5',0,'2026-06-21 17:56:34','2026-06-21 17:56:34',NULL,3,NULL,NULL,NULL);
INSERT INTO `tf_sys_dept` VALUES ('后端开发组',0,'后端技术开发',1,'BACKEND','王工','13800138002','backend@example.com',6,12,'5853f6b5-32ff-453a-9e68-b744ed5ddde6',0,'2026-06-21 17:56:34','2026-06-21 17:56:34',NULL,1,NULL,NULL,NULL);
INSERT INTO `tf_sys_dept` VALUES ('前端开发组',0,'前端技术开发',2,'FRONTEND','陈工','13800138003','frontend@example.com',6,13,'7f31aef9-995e-4f71-9507-54a58016fd40',0,'2026-06-21 17:56:34','2026-06-21 17:56:34',NULL,1,NULL,NULL,NULL);
/*!40000 ALTER TABLE `tf_sys_dept` ENABLE KEYS */;
UNLOCK TABLES;

LOCK TABLES `tf_sys_position` WRITE;
/*!40000 ALTER TABLE `tf_sys_position` DISABLE KEYS */;
INSERT INTO `tf_sys_position` VALUES ('技术总监','TECH_DIRECTOR',1,0,'技术部门负责人',1,'97b82fc9-b4ef-465e-99b1-362a8ee57398',0,'2026-06-21 17:56:34','2026-06-21 17:56:34',NULL,1,NULL,NULL,NULL);
INSERT INTO `tf_sys_position` VALUES ('高级工程师','SR_ENGINEER',2,0,'高级技术岗位',2,'95d24278-cacf-477d-89e1-1b3031eca963',0,'2026-06-21 17:56:34','2026-06-21 17:56:34',NULL,1,NULL,NULL,NULL);
INSERT INTO `tf_sys_position` VALUES ('工程师','ENGINEER',3,0,'技术岗位',3,'12f4622b-78d2-40a1-851f-bee3d12b934b',0,'2026-06-21 17:56:34','2026-06-21 17:56:34',NULL,1,NULL,NULL,NULL);
INSERT INTO `tf_sys_position` VALUES ('产品经理','PRODUCT_MANAGER',4,0,'产品管理岗位',4,'3736360d-3846-42e3-9965-b0e277061226',0,'2026-06-21 17:56:34','2026-06-21 17:56:34',NULL,1,NULL,NULL,NULL);
INSERT INTO `tf_sys_position` VALUES ('运营专员','OPERATOR',5,0,'运营岗位',5,'4ec5f965-aa3e-44f1-bff5-4bd8aa88c784',0,'2026-06-21 17:56:34','2026-06-21 17:56:34',NULL,1,NULL,NULL,NULL);
INSERT INTO `tf_sys_position` VALUES ('HR专员','HR_STAFF',6,0,'人事专员',6,'3441b885-ce43-40a3-979d-bec1ccdb4d65',0,'2026-06-21 17:56:34','2026-06-21 17:56:34',NULL,1,NULL,NULL,NULL);
/*!40000 ALTER TABLE `tf_sys_position` ENABLE KEYS */;
UNLOCK TABLES;

LOCK TABLES `tf_sys_notice` WRITE;
/*!40000 ALTER TABLE `tf_sys_notice` DISABLE KEYS */;
INSERT INTO `tf_sys_notice` VALUES ('系统上线公告','2','<p>欢迎使用 FastApiAdmin 系统！</p><p>这是一个功能强大的权限管理系统，支持多租户、角色权限控制等功能。</p>',0,'系统上线公告',1,'35a62230-c421-48a0-abea-ec66557d3671',0,'2026-06-21 17:56:34','2026-06-21 17:56:34',NULL,1,NULL,NULL,NULL);
INSERT INTO `tf_sys_notice` VALUES ('系统维护通知','1','<p>系统将于本周六凌晨2:00-4:00进行例行维护，请提前保存工作。</p>',0,'系统维护通知',2,'6a0e7b40-77ec-4aa6-b23d-bdb0f8007c89',0,'2026-06-21 17:56:34','2026-06-21 17:56:34',NULL,1,NULL,NULL,NULL);
INSERT INTO `tf_sys_notice` VALUES ('新功能发布','2','<p>本次更新新增了工作流引擎、代码生成器等功能，欢迎体验！</p>',0,'新功能发布',3,'b2caa489-b40d-4009-9b00-ea6c4481e94c',0,'2026-06-21 17:56:34','2026-06-21 17:56:34',NULL,1,NULL,NULL,NULL);
INSERT INTO `tf_sys_notice` VALUES ('安全更新提醒','1','<p>请所有用户尽快更新密码，建议使用至少8位包含大小写字母、数字和特殊字符的强密码。</p><p>更新方法：登录后进入「个人中心」->「修改密码」。</p>',0,'安全更新提醒',4,'5a034c95-bd7a-4043-b83a-c8525e99a970',0,'2026-06-21 17:56:34','2026-06-21 17:56:34',NULL,1,NULL,NULL,NULL);
INSERT INTO `tf_sys_notice` VALUES ('节假日值班安排','1','<p>春节假期（2月10日-2月17日）期间系统值班安排如下：</p><p>联系电话：138-0000-0000</p><p>紧急问题请直接联系值班人员。</p>',0,'节假日值班通知',5,'6cb749d8-60ba-414a-b87b-ffade9364515',0,'2026-06-21 17:56:34','2026-06-21 17:56:34',NULL,1,NULL,NULL,NULL);
INSERT INTO `tf_sys_notice` VALUES ('v2.0 版本升级公告','2','<p>v2.0 大版本即将发布，主要更新：</p><ul><li>全新工作流引擎</li><li>AI助手集成</li><li>代码生成器增强</li><li>性能优化 30%</li></ul><p>升级时间另行通知。</p>',0,'v2.0 版本升级公告',6,'be8cda15-b6a9-4603-80c8-956452942e93',0,'2026-06-21 17:56:34','2026-06-21 17:56:34',NULL,1,NULL,NULL,NULL);
/*!40000 ALTER TABLE `tf_sys_notice` ENABLE KEYS */;
UNLOCK TABLES;

LOCK TABLES `tf_example_demo` WRITE;
/*!40000 ALTER TABLE `tf_example_demo` DISABLE KEYS */;
INSERT INTO `tf_example_demo` VALUES (1,'c7239ada-2add-40e6-8264-41772f39a4c1','用户管理模块',0,'用户管理核心模块',15,15000,99.99,1,'2025-06-01','09:00:00','2025-06-01 09:00:00','用户管理模块提供用户注册、登录、权限分配、个人中心等完整功能。','{\"tags\": [\"user\", \"auth\"], \"author\": \"admin\", \"version\": \"1.0\"}',1,NULL,NULL,NULL,0,'2026-06-21 17:56:34','2026-06-21 17:56:34',NULL);
INSERT INTO `tf_example_demo` VALUES (2,'63af91f0-14a7-4970-ad1b-161b076a38f4','订单支付模块',0,'订单与支付核心模块',28,300000,199.5,1,'2025-06-15','14:30:00','2025-06-15 14:30:00','订单支付模块支持微信支付、支付宝、银行卡等多种支付方式，包含支付回调、退款处理等。','{\"tags\": [\"order\", \"payment\", \"refund\"], \"author\": \"payment-team\", \"version\": \"2.1\"}',1,NULL,NULL,NULL,0,'2026-06-21 17:56:34','2026-06-21 17:56:34',NULL);
INSERT INTO `tf_example_demo` VALUES (3,'f64c1d10-17c2-403f-bebc-df8359978296','消息通知模块',1,'消息通知服务模块（开发中）',8,5000,0,0,'2025-07-01','08:00:00','2025-07-01 08:00:00','消息通知模块支持站内信、邮件、短信等多渠道通知推送。','{\"tags\": [\"notification\", \"email\", \"sms\"], \"author\": \"dev-team\", \"version\": \"0.9\"}',1,NULL,NULL,NULL,0,'2026-06-21 17:56:34','2026-06-21 17:56:34',NULL);
INSERT INTO `tf_example_demo` VALUES (4,'ccff8471-9b95-42da-a377-04a978730f58','数据分析报表',0,'高级数据分析与报表模块',42,1000000,499,1,'2025-08-01','10:00:00','2025-08-01 10:00:00','数据分析报表模块提供可视化图表、数据导出、实时监控大屏等高级分析功能。','{\"tags\": [\"analytics\", \"dashboard\", \"report\", \"chart\"], \"author\": \"data-team\", \"version\": \"3.0\"}',1,NULL,NULL,NULL,0,'2026-06-21 17:56:34','2026-06-21 17:56:34',NULL);
INSERT INTO `tf_example_demo` VALUES (5,'e8735f84-3e76-48d5-afb8-a32580c8ad38','文件存储服务',0,'文件存储与 CDN 加速服务',20,50000,29.9,1,'2025-09-01','16:00:00','2025-09-01 16:00:00','文件存储服务支持本地存储、阿里云OSS、腾讯云COS等多种存储后端，提供文件上传、下载、预览等接口。','{\"tags\": [\"storage\", \"oss\", \"upload\"], \"author\": \"infra-team\", \"version\": \"1.5\"}',1,NULL,NULL,NULL,0,'2026-06-21 17:56:34','2026-06-21 17:56:34',NULL);
INSERT INTO `tf_example_demo` VALUES (6,'693ecdc1-8872-4a8e-a048-7181d5624454','测试占位模块',1,'仅用于测试空值处理',NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,'null',1,NULL,NULL,NULL,0,'2026-06-21 17:56:34','2026-06-21 17:56:34',NULL);
/*!40000 ALTER TABLE `tf_example_demo` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

