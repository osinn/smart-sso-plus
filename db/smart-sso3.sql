/*
 Navicat Premium Dump SQL

 Source Server         : local
 Source Server Type    : MySQL
 Source Server Version : 90702 (9.7.2)
 Source Host           : localhost:3306
 Source Schema         : smart-sso

 Target Server Type    : MySQL
 Target Server Version : 90702 (9.7.2)
 File Encoding         : 65001

 Date: 31/08/2026 18:02:23
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for member_user_account
-- ----------------------------
DROP TABLE IF EXISTS `member_user_account`;
CREATE TABLE `member_user_account`  (
  `id` bigint NOT NULL COMMENT '账号ID',
  `app_id` bigint NULL DEFAULT NULL COMMENT '应用id',
  `sso_member_id` int NULL DEFAULT NULL COMMENT 'SSO会员id',
  `member_id` bigint NOT NULL COMMENT '会员ID',
  `grant_type` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '账号类型（如：mobile, email, wechat, qq等）',
  `account_value` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '账号值（手机号、邮箱、第三方openId等）',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '密码',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '状态：0禁用 1正常',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `register_ip` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '注册 IP',
  `login_ip` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '' COMMENT '最后登录IP',
  `login_date` datetime NULL DEFAULT NULL COMMENT '最后登录时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_account`(`grant_type` ASC, `account_value` ASC) USING BTREE,
  INDEX `idx_member_id`(`member_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '会员用户SSO登录账号表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of member_user_account
-- ----------------------------
INSERT INTO `member_user_account` VALUES (1, NULL, NULL, 1111, 'ACCOUNT', 'demo', '26524bdf4ea266f131566a89e8f4972c', 1, '2026-08-31 16:26:56', NULL, '1', '', '2026-08-31 17:07:29');

-- ----------------------------
-- Table structure for sso_member
-- ----------------------------
DROP TABLE IF EXISTS `sso_member`;
CREATE TABLE `sso_member`  (
  `id` bigint NOT NULL COMMENT '统一会员ID',
  `member_no` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '统一会员编号',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '状态：0禁用 1正常',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_member_no`(`member_no` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'SSO统一会员表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sso_member
-- ----------------------------

-- ----------------------------
-- Table structure for sys_app
-- ----------------------------
DROP TABLE IF EXISTS `sys_app`;
CREATE TABLE `sys_app`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `code` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '编码',
  `name` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '名称',
  `sort` int NOT NULL COMMENT '排序',
  `is_enable` int NOT NULL COMMENT '是否启用',
  `client_id` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '客户端ID',
  `client_secret` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '客户端密钥',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime NOT NULL COMMENT '更新时间',
  `update_by_id` bigint NULL DEFAULT NULL,
  `create_by_id` bigint NULL DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `unique_code`(`code` ASC) USING BTREE,
  UNIQUE INDEX `unique_client_id`(`client_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 86 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '应用表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_app
-- ----------------------------
INSERT INTO `sys_app` VALUES (1, 'smart-sso-server', '单点登录权限管理系统', 20, 1, '1000', 'rokY9BdKh5bHiX/zL26qOg==', '2015-06-02 11:31:44', '2026-08-13 16:03:18', NULL, NULL, 0);
INSERT INTO `sys_app` VALUES (81, 'smart-sso-demo', 'Demo系统', 15, 1, '1001', 'kpA1y7k1uyrcoGhrKvA1Ag==', '2015-11-08 17:16:39', '2024-07-16 11:29:10', NULL, NULL, 0);
INSERT INTO `sys_app` VALUES (82, 'smart-sso-demo-h5', '前后端分离Demo系统', 10, 1, '1002', '3vjPTgn+9XwV+Q6PRUA5oQ==', '2015-11-08 17:16:39', '2015-11-08 17:16:39', NULL, NULL, 0);
INSERT INTO `sys_app` VALUES (85, 'h5-2', '前后端分离2', 1, 1, '1003', 'be29f979a0c3f844f0021b6633ad3a4', '2026-08-13 13:53:07', '2026-08-13 13:53:07', NULL, NULL, 0);

-- ----------------------------
-- Table structure for sys_office
-- ----------------------------
DROP TABLE IF EXISTS `sys_office`;
CREATE TABLE `sys_office`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `parent_id` bigint NULL DEFAULT NULL COMMENT '父ID',
  `name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '名称',
  `sort` int NOT NULL COMMENT '排序',
  `is_enable` int NOT NULL COMMENT '是否启用',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime NOT NULL COMMENT '更新时间',
  `update_by_id` bigint NULL DEFAULT NULL,
  `create_by_id` bigint NULL DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '机构' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_office
-- ----------------------------
INSERT INTO `sys_office` VALUES (1, NULL, 'TT公司', 30, 1, '2015-06-02 11:31:44', '2024-07-16 11:28:48', NULL, NULL, 0);
INSERT INTO `sys_office` VALUES (2, 1, 'XX部门', 30, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_office` VALUES (3, 1, 'YY部门', 20, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);

-- ----------------------------
-- Table structure for sys_permission
-- ----------------------------
DROP TABLE IF EXISTS `sys_permission`;
CREATE TABLE `sys_permission`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `app_id` bigint NOT NULL COMMENT '应用ID',
  `parent_id` bigint NULL DEFAULT NULL COMMENT '父ID',
  `name` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '名称',
  `url` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '权限URL',
  `sort` int NOT NULL COMMENT '排序',
  `icon` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '图标',
  `is_menu` int NOT NULL COMMENT '是否菜单',
  `is_enable` int NOT NULL COMMENT '是否启用',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime NOT NULL COMMENT '更新时间',
  `update_by_id` bigint NULL DEFAULT NULL,
  `create_by_id` bigint NULL DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 70 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '权限表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_permission
-- ----------------------------
INSERT INTO `sys_permission` VALUES (2, 1, NULL, '应用管理', '/admin/app', 59, 'fa fa-th-large', 1, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (3, 1, NULL, '用户管理', '/admin/user', 79, 'fa-user', 1, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (4, 1, NULL, '角色管理', '/admin/role', 69, 'fa-briefcase', 1, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (5, 1, NULL, '权限管理', '/admin/permission', 29, 'fa-key', 1, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (6, 1, 2, '应用新增', '/admin/app/edit', 4, 'fa-plus-circle blue', 0, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (7, 1, 2, '应用启/禁用', '/admin/app/enable', 3, 'fa-lock orange', 0, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (9, 1, 2, '应用删除', '/admin/app/delete', 1, 'fa-trash-o red', 0, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (10, 1, 3, '用户新增', '/admin/user/edit', 6, 'fa-plus-circle blue', 0, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (11, 1, 3, '用户启/禁用', '/admin/user/enable', 5, 'fa-lock orange', 0, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (13, 1, 3, '用户删除', '/admin/user/delete', 3, 'fa-trash-o red', 0, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (14, 1, 3, '重置密码', '/admin/user/resetPassword', 2, 'fa-key grey', 0, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (16, 1, 4, '角色新增', '/admin/role/edit', 5, 'fa-plus-circle blue', 0, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (17, 1, 4, '角色启/禁用', '/admin/role/enable', 4, 'fa-lock orange', 0, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (19, 1, 4, '角色删除', '/admin/role/delete', 2, 'fa-trash-o red', 0, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (20, 1, 4, '角色授权', '/admin/role/allocate', 1, 'fa-cog grey', 0, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (22, 1, 2, '应用列表', '/admin/app/list', 5, '', 0, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (23, 1, 3, '用户列表', '/admin/user/list', 7, '', 0, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (24, 1, 4, '角色列表', '/admin/role/list', 6, '', 0, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (25, 1, 5, '权限树列表', '/admin/permission/nodes', 1, '', 0, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (26, 1, 2, '应用保存', '/admin/app/save', 1, '', 0, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (27, 1, 3, '用户保存', '/admin/user/save', 1, '', 0, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (28, 1, 4, '角色保存', '/admin/role/save', 1, '', 0, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (29, 1, 5, '权限保存', '/admin/permission/save', 1, '', 0, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (30, 1, 5, '权限删除', '/admin/permission/delete', 1, '', 0, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (33, 81, NULL, '菜单1', '/admin/menu1', 100, 'fa-user', 1, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (35, 81, 33, '菜单1新增', '/admin/menu1/edit', 1, '', 0, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (36, 81, 33, '菜单1删除', '/admin/menu1/delete', 1, '', 0, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (39, 1, NULL, '导航栏', '/admin/admin/menu', 99, '', 0, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (41, 1, NULL, '个人中心', '/admin/profile', 89, 'fa fa-desktop', 1, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (42, 1, 41, '修改密码', '/admin/profile/savePassword', 1, '', 0, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (44, 82, NULL, '栏目管理', '/admin/channel', 100, 'fa fa-th-large', 1, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (47, 82, NULL, '底部菜单管理', '/admin/menu', 110, 'fa fa-list-alt', 1, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (48, 82, NULL, '文章管理', '/admin/article', 90, 'fa fa-file-text', 1, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (49, 82, NULL, '产品管理', '/admin/product', 70, 'fa fa-file-powerpoint-o', 1, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (50, 82, NULL, '产品规格', '/admin/spec', 75, 'fa fa-cubes', 1, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (55, 82, NULL, '首页幻灯片管理', '/admin/slide', 120, 'fa fa-sliders', 1, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (56, 82, NULL, '底部菜单配置', '/admin/channelMenu/edit', 105, 'fa fa-cog', 1, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (59, 81, NULL, '菜单2', '/admin/menu2', 90, '', 1, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (60, 1, NULL, '机构管理', '/admin/office', 80, 'fa-cogs', 1, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (61, 1, 60, '机构列表', '/admin/office/list', 5, '', 0, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (62, 1, 60, '机构新增', '/admin/app/edit', 4, 'fa-plus-circle blue', 0, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (63, 1, 60, '机构启/禁用', '/admin/office/enable', 3, 'fa-lock orange', 0, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (65, 1, 60, '机构删除', '/admin/office/delete', 1, 'fa-trash-o red', 0, 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (66, 1, NULL, '登录用户管理', '/admin/login-user', 1, 'fa-users', 1, 1, '2025-03-28 15:05:31', '2025-03-28 15:05:31', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (67, 1, 66, '登录用户列表', '/admin/login-user/list', 5, '', 0, 1, '2025-03-31 15:52:25', '2025-03-31 15:52:25', NULL, NULL, 0);
INSERT INTO `sys_permission` VALUES (68, 1, 66, '登录用户下线', '/admin/login-user/logout', 2, '', 0, 1, '2025-03-31 15:52:55', '2025-03-31 15:53:33', NULL, NULL, 0);

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '名称',
  `sort` int NOT NULL COMMENT '排序',
  `description` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '描述',
  `is_enable` int NOT NULL COMMENT '是否启用',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime NOT NULL COMMENT '更新时间',
  `update_by_id` bigint NULL DEFAULT NULL,
  `create_by_id` bigint NULL DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '角色表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role
-- ----------------------------
INSERT INTO `sys_role` VALUES (1, '系统管理员', 999, '系统管理员', 1, '2015-06-02 11:31:44', '2015-06-02 11:31:44', NULL, NULL, 0);
INSERT INTO `sys_role` VALUES (2, '演示', 1, '演示', 1, '2026-08-13 09:34:11', '2026-08-13 09:34:16', NULL, NULL, 0);

-- ----------------------------
-- Table structure for sys_role_permission
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_permission`;
CREATE TABLE `sys_role_permission`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `permission_id` bigint NOT NULL COMMENT '权限ID',
  `app_id` bigint NOT NULL,
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `create_by_id` bigint NULL DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 525 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '角色权限表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role_permission
-- ----------------------------
INSERT INTO `sys_role_permission` VALUES (345, 1, 33, 81, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (346, 1, 35, 81, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (347, 1, 36, 81, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (348, 1, 59, 81, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (349, 1, 55, 82, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (350, 1, 47, 82, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (351, 1, 56, 82, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (352, 1, 44, 82, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (353, 1, 48, 82, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (354, 1, 50, 82, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (355, 1, 49, 82, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (490, 1, 39, 1, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (491, 1, 41, 1, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (492, 1, 42, 1, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (493, 1, 60, 1, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (494, 1, 61, 1, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (495, 1, 62, 1, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (496, 1, 63, 1, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (497, 1, 65, 1, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (498, 1, 3, 1, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (499, 1, 23, 1, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (500, 1, 10, 1, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (501, 1, 11, 1, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (502, 1, 13, 1, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (503, 1, 14, 1, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (504, 1, 27, 1, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (505, 1, 4, 1, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (506, 1, 24, 1, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (507, 1, 16, 1, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (508, 1, 17, 1, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (509, 1, 19, 1, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (510, 1, 20, 1, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (511, 1, 28, 1, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (512, 1, 2, 1, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (513, 1, 22, 1, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (514, 1, 6, 1, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (515, 1, 7, 1, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (516, 1, 9, 1, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (517, 1, 26, 1, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (518, 1, 5, 1, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (519, 1, 25, 1, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (520, 1, 29, 1, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (521, 1, 30, 1, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (522, 1, 66, 1, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (523, 1, 67, 1, NULL, NULL, 0);
INSERT INTO `sys_role_permission` VALUES (524, 1, 68, 1, NULL, NULL, 0);

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `office_id` bigint NOT NULL COMMENT '机构ID',
  `name` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '姓名',
  `account` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '登录名',
  `password` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '密码(加密)',
  `last_login_time` datetime NULL DEFAULT NULL COMMENT '最后登录时间',
  `login_count` int NOT NULL COMMENT '登录总次数',
  `is_enable` int NOT NULL COMMENT '是否启用',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime NOT NULL COMMENT '更新时间',
  `update_by_id` bigint NULL DEFAULT NULL,
  `create_by_id` bigint NULL DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '用户表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (2, 3, 'Joe', 'admin', '26524bdf4ea266f131566a89e8f4972c', '2026-08-31 15:39:39', 93, 1, '2015-06-02 11:31:56', '2026-08-31 15:39:39', NULL, NULL, 0);

-- ----------------------------
-- Table structure for sys_user_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_role`;
CREATE TABLE `sys_user_role`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL COMMENT '用户ID ',
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `create_by_id` bigint NULL DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 34 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '用户角色表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user_role
-- ----------------------------
INSERT INTO `sys_user_role` VALUES (33, 2, 1, NULL, NULL, 0);

-- ----------------------------
-- Table structure for tbl_member_user
-- ----------------------------
DROP TABLE IF EXISTS `tbl_member_user`;
CREATE TABLE `tbl_member_user`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `nickname` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '用户昵称',
  `name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '真实名字',
  `sex` tinyint NULL DEFAULT NULL COMMENT '性别',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '头像',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '状态',
  `mobile` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '手机号',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '邮箱',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '密码',
  `register_ip` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '注册 IP',
  `login_ip` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '' COMMENT '最后登录IP',
  `login_date` datetime NULL DEFAULT NULL COMMENT '最后登录时间',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `create_by_id` bigint NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '会员表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of tbl_member_user
-- ----------------------------

-- ----------------------------
-- Table structure for tbl_member_user_copy1
-- ----------------------------
DROP TABLE IF EXISTS `tbl_member_user_copy1`;
CREATE TABLE `tbl_member_user_copy1`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `nickname` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '用户昵称',
  `name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '真实名字',
  `sex` tinyint NULL DEFAULT NULL COMMENT '性别',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '头像',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '状态',
  `mobile` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '手机号',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '邮箱',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '密码',
  `register_ip` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '注册 IP',
  `login_ip` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '' COMMENT '最后登录IP',
  `login_date` datetime NULL DEFAULT NULL COMMENT '最后登录时间',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `create_by_id` bigint NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '会员表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of tbl_member_user_copy1
-- ----------------------------

SET FOREIGN_KEY_CHECKS = 1;
