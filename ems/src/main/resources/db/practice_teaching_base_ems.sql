/*
 Navicat Premium Data Transfer

 Source Server         : mysql-localhost
 Source Server Type    : MySQL
 Source Server Version : 80021
 Source Host           : localhost:3306
 Source Schema         : practice_teaching_base_ems

 Target Server Type    : MySQL
 Target Server Version : 80021
 File Encoding         : 65001

 Date: 08/09/2021 22:17:24
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for ems_equ_approval
-- ----------------------------
DROP TABLE IF EXISTS `ems_equ_approval`;
CREATE TABLE `ems_equ_approval`  (
  `id` int(0) NOT NULL AUTO_INCREMENT,
  `user_id` int(0) NOT NULL COMMENT '申请人id',
  `equ_id` int(0) NOT NULL COMMENT '申请设备id',
  `equ_quantity` int(0) DEFAULT NULL COMMENT '申请数量',
  `equ_use_cate` int(0) DEFAULT NULL COMMENT '申请设备的使用方向',
  `approval_time` datetime(0) DEFAULT NULL COMMENT '用户发出申请的时间',
  `equ_use_time` datetime(0) DEFAULT NULL COMMENT '开始使用设备的时间',
  `equ_day` int(0) DEFAULT NULL COMMENT '借用设备的天数',
  `equ_return_time` datetime(0) DEFAULT NULL COMMENT '返还使用设备的时间',
  `approval_status_id` int(0) DEFAULT NULL COMMENT '申请审核状态',
  `parent_id` int(0) DEFAULT NULL COMMENT '父申请',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 214 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of ems_equ_approval
-- ----------------------------
INSERT INTO `ems_equ_approval` VALUES (199, 3, 2, 100, 3, '2021-05-08 17:40:08', '2021-05-03 09:00:00', 5, NULL, 4, NULL, NULL);
INSERT INTO `ems_equ_approval` VALUES (200, 3, 3, 10, 2, '2021-05-08 17:40:36', '2021-05-03 06:00:00', 3, NULL, 3, NULL, NULL);
INSERT INTO `ems_equ_approval` VALUES (204, 101, 6, 10, 4, '2021-05-08 21:19:12', '2021-05-03 06:00:00', 1, NULL, 4, NULL, NULL);
INSERT INTO `ems_equ_approval` VALUES (207, 284, 233, 110, 2, '2021-05-08 21:26:33', '2021-05-03 07:00:00', 7, '2021-05-08 21:31:51', 6, NULL, NULL);
INSERT INTO `ems_equ_approval` VALUES (212, 101, 1, 100, 4, '2021-05-09 08:13:35', '2021-05-10 06:00:00', 7, NULL, 1, NULL, NULL);
INSERT INTO `ems_equ_approval` VALUES (213, 101, 3, 4, 1, '2021-05-09 08:29:33', '2021-05-09 08:30:13', 7, '2021-05-09 08:30:20', 8, NULL, NULL);
INSERT INTO `ems_equ_approval` VALUES (214, 101, 3, 6, 1, '2021-05-09 08:29:33', '2021-05-09 08:30:13', 7, '2021-05-09 08:30:20', 7, 213, NULL);

-- ----------------------------
-- Table structure for ems_equ_approval_log
-- ----------------------------
DROP TABLE IF EXISTS `ems_equ_approval_log`;
CREATE TABLE `ems_equ_approval_log`  (
  `id` int(0) NOT NULL AUTO_INCREMENT,
  `user_id` int(0) NOT NULL COMMENT '申请人id',
  `equ_id` int(0) NOT NULL COMMENT '申请设备id',
  `equ_quantity` int(0) DEFAULT NULL COMMENT '申请数量',
  `equ_use_cate` int(0) DEFAULT NULL COMMENT '申请使用方向',
  `approval_time` datetime(0) DEFAULT NULL COMMENT '用户发出申请的时间',
  `equ_use_time` datetime(0) DEFAULT NULL COMMENT '开始使用设备的时间',
  `equ_day` int(0) DEFAULT NULL COMMENT '借用天数',
  `equ_return_time` datetime(0) DEFAULT NULL COMMENT '返还使用设备的时间',
  `approval_status_id` int(0) DEFAULT NULL COMMENT 'log数据表中，1代表正常入库设备，2代表损坏报废设备。',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  `origin_id` int(0) DEFAULT NULL COMMENT '部分申请记录的来源id',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 130 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of ems_equ_approval_log
-- ----------------------------
INSERT INTO `ems_equ_approval_log` VALUES (127, 3, 1, 89, 1, '2021-05-08 17:39:48', '2021-05-08 17:46:04', 7, '2021-05-08 17:46:12', 1, NULL, 198);
INSERT INTO `ems_equ_approval_log` VALUES (128, 3, 1, 11, 1, '2021-05-08 17:39:48', '2021-05-08 17:46:04', 7, '2021-05-08 17:46:12', 2, NULL, 198);
INSERT INTO `ems_equ_approval_log` VALUES (129, 4, 6, 90, 2, '2021-05-08 21:29:05', '2021-05-09 00:09:08', 5, '2021-05-09 00:09:18', 1, '比赛用', 209);
INSERT INTO `ems_equ_approval_log` VALUES (130, 4, 6, 10, 2, '2021-05-08 21:29:05', '2021-05-09 00:09:08', 5, '2021-05-09 00:09:18', 2, '比赛用', 209);

-- ----------------------------
-- Table structure for ems_equ_approval_status
-- ----------------------------
DROP TABLE IF EXISTS `ems_equ_approval_status`;
CREATE TABLE `ems_equ_approval_status`  (
  `id` int(0) NOT NULL AUTO_INCREMENT COMMENT '状态id',
  `status` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '设备审核状态',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of ems_equ_approval_status
-- ----------------------------
INSERT INTO `ems_equ_approval_status` VALUES (1, '待审核', '管理员还未查看');
INSERT INTO `ems_equ_approval_status` VALUES (2, '审核中', '管理员点击查看被申请的设备');
INSERT INTO `ems_equ_approval_status` VALUES (3, '审核通过', '管理员通过申请');
INSERT INTO `ems_equ_approval_status` VALUES (4, '审核不通过', '管理员驳回申请');
INSERT INTO `ems_equ_approval_status` VALUES (5, '设备使用中', '用户正在使用设备');
INSERT INTO `ems_equ_approval_status` VALUES (6, '设备已归还', '用户已经将设备归还');
INSERT INTO `ems_equ_approval_status` VALUES (7, '设备已入库', '用户归还的设备一切正常，管理员已将其入库');
INSERT INTO `ems_equ_approval_status` VALUES (8, '设备维修中', '用户归还的设备有故障，需要将其维修');
INSERT INTO `ems_equ_approval_status` VALUES (9, '设备已报废', '用户归还的设备完全损坏，需要将报废');

-- ----------------------------
-- Table structure for ems_equ_cate
-- ----------------------------
DROP TABLE IF EXISTS `ems_equ_cate`;
CREATE TABLE `ems_equ_cate`  (
  `id` int(0) NOT NULL AUTO_INCREMENT COMMENT '类别id',
  `cate_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '类别名称',
  `cate_desc` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '类别描述',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of ems_equ_cate
-- ----------------------------
INSERT INTO `ems_equ_cate` VALUES (1, '机械设备', '电子元器件、机械设备，硬');
INSERT INTO `ems_equ_cate` VALUES (2, '化学设备', '化学属性设备，危');
INSERT INTO `ems_equ_cate` VALUES (3, '电子设备', '电子设备，贵');
INSERT INTO `ems_equ_cate` VALUES (4, '光学仪器', NULL);
INSERT INTO `ems_equ_cate` VALUES (5, '计量仪器', NULL);
INSERT INTO `ems_equ_cate` VALUES (6, '检测仪器', NULL);
INSERT INTO `ems_equ_cate` VALUES (7, '教学仪器', NULL);
INSERT INTO `ems_equ_cate` VALUES (8, '实验室耗材', NULL);

-- ----------------------------
-- Table structure for ems_equ_discard
-- ----------------------------
DROP TABLE IF EXISTS `ems_equ_discard`;
CREATE TABLE `ems_equ_discard`  (
  `id` int(0) NOT NULL AUTO_INCREMENT COMMENT '设备报废编号',
  `equ_id` int(0) NOT NULL COMMENT '报废设备id（fk）',
  `discard_type_id` int(0) NOT NULL COMMENT '报废类型（0-人为破坏；1-自然老化；2-其他原因）',
  `discard_time` datetime(0) NOT NULL COMMENT '报废日期',
  `discard_person` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '报废负责人',
  `discard_to` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '废品去向（说明废品怎么处理）',
  `discard_money` decimal(10, 2) DEFAULT NULL COMMENT '处理收支',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `equdiscard_fk_equid`(`equ_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for ems_equ_hire
-- ----------------------------
DROP TABLE IF EXISTS `ems_equ_hire`;
CREATE TABLE `ems_equ_hire`  (
  `id` int(0) NOT NULL AUTO_INCREMENT COMMENT '设备租赁编号',
  `equ_id` int(0) NOT NULL COMMENT '设备id（fk）',
  `hire_state` int(0) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for ems_equ_repair
-- ----------------------------
DROP TABLE IF EXISTS `ems_equ_repair`;
CREATE TABLE `ems_equ_repair`  (
  `id` int(0) NOT NULL AUTO_INCREMENT COMMENT '设备维修编号',
  `equ_id` int(0) NOT NULL COMMENT '设备id（fk）',
  `down_time` datetime(0) NOT NULL COMMENT '故障时间',
  `repair_time` datetime(0) NOT NULL COMMENT '送修时间',
  `repair_person` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '送修负责人',
  `repair_factory` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '维修厂家',
  `repair_part` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '维修部位',
  `repair_time_cost` int(0) DEFAULT NULL COMMENT '维修时长（天）',
  `repair_money_cost` decimal(10, 2) NOT NULL COMMENT '维修花费价钱（元）',
  `repair_details` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '故障说明',
  `remark` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `equrepair_fk_equid`(`equ_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for ems_equ_state
-- ----------------------------
DROP TABLE IF EXISTS `ems_equ_state`;
CREATE TABLE `ems_equ_state`  (
  `id` int(0) NOT NULL COMMENT '自增主键',
  `equ_state` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'equ_state（1-停用；2-使用；3-借出；4-报废）',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of ems_equ_state
-- ----------------------------
INSERT INTO `ems_equ_state` VALUES (1, '可借用', NULL);
INSERT INTO `ems_equ_state` VALUES (2, '使用中', NULL);
INSERT INTO `ems_equ_state` VALUES (3, '维修中', NULL);
INSERT INTO `ems_equ_state` VALUES (4, '已停用', NULL);
INSERT INTO `ems_equ_state` VALUES (5, '已报废', NULL);

-- ----------------------------
-- Table structure for ems_equ_use
-- ----------------------------
DROP TABLE IF EXISTS `ems_equ_use`;
CREATE TABLE `ems_equ_use`  (
  `id` int(0) NOT NULL AUTO_INCREMENT COMMENT '使用记录流水',
  `equ_id` int(0) NOT NULL COMMENT '设备id（fk）',
  `cate_id` int(0) NOT NULL COMMENT '方向类别id',
  `equ_use_time` datetime(0) DEFAULT NULL COMMENT '参加科研、活动时间（即用户申请使用设备审批通过的时间）',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of ems_equ_use
-- ----------------------------
INSERT INTO `ems_equ_use` VALUES (1, 1, 1, '2021-03-09 17:44:47', '');
INSERT INTO `ems_equ_use` VALUES (2, 1, 2, '2021-03-09 19:40:20', '');
INSERT INTO `ems_equ_use` VALUES (3, 1, 3, '2021-03-09 19:40:29', '');
INSERT INTO `ems_equ_use` VALUES (4, 1, 4, '2021-03-09 19:40:44', '');
INSERT INTO `ems_equ_use` VALUES (5, 2, 4, '2021-03-09 19:52:34', '');

-- ----------------------------
-- Table structure for ems_equ_use_cate
-- ----------------------------
DROP TABLE IF EXISTS `ems_equ_use_cate`;
CREATE TABLE `ems_equ_use_cate`  (
  `id` int(0) NOT NULL AUTO_INCREMENT COMMENT '方向类别id',
  `use_cate` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '设备参加活动的类别',
  `use_cate_desc` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '活动类别详细信息',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of ems_equ_use_cate
-- ----------------------------
INSERT INTO `ems_equ_use_cate` VALUES (1, '科研项目使用', '');
INSERT INTO `ems_equ_use_cate` VALUES (2, '参加比赛使用', '');
INSERT INTO `ems_equ_use_cate` VALUES (3, '老师授课使用', '');
INSERT INTO `ems_equ_use_cate` VALUES (4, '学生个人使用', '');
INSERT INTO `ems_equ_use_cate` VALUES (5, '校外借用', '');
INSERT INTO `ems_equ_use_cate` VALUES (6, '其他用途', '');

-- ----------------------------
-- Table structure for ems_equipment
-- ----------------------------
DROP TABLE IF EXISTS `ems_equipment`;
CREATE TABLE `ems_equipment`  (
  `id` int(0) NOT NULL AUTO_INCREMENT COMMENT '设备id，自增主键',
  `equ_code` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '设备编号，唯一索引',
  `equ_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '设备名称',
  `equ_cate` int(0) DEFAULT NULL COMMENT '设备类别id（fk）',
  `equ_firm` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '设备生产厂商',
  `equ_model` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '设备型号',
  `equ_standard` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '设备规格',
  `equ_brand` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '设备品牌',
  `equ_other_param` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '设备其他信息（主要电气及性能参数）',
  `equ_price` double(10, 2) DEFAULT NULL COMMENT '设备单价',
  `equ_quantity` int(0) DEFAULT NULL COMMENT '设备数量',
  `out_firm_time` datetime(0) DEFAULT NULL COMMENT '出厂日期',
  `purchase_time` datetime(0) DEFAULT NULL COMMENT '购置日期',
  `storage_time` datetime(0) DEFAULT NULL COMMENT '入库日期',
  `equ_life` int(0) DEFAULT NULL COMMENT '使用年限',
  `equ_room` int(0) NOT NULL COMMENT '存放的实践室id（fk）',
  `equ_user` int(0) NOT NULL COMMENT '负责人id（fk）',
  `equ_state` int(0) NOT NULL COMMENT '设备目前状态id（fk）',
  `use_count` int(0) DEFAULT NULL COMMENT '设备使用次数',
  `equ_picture` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '设备图片',
  `remark` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 236 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of ems_equipment
-- ----------------------------
INSERT INTO `ems_equipment` VALUES (1, 'MEC10011', '扳手', 1, '显微镜公司', 'M型显微镜', '1000万倍显微', '超级牌', '其他有关显微镜的信息', 167.00, 9909, '2019-01-01 01:01:01', '2020-02-02 02:02:02', '2021-04-21 14:58:17', 10, 1, 102, 1, 0, 'http://img.djosimon.top/6801bb33983f4a54a28870863813d2a5.jpg', '一点备注信息');
INSERT INTO `ems_equipment` VALUES (2, 'CHE10011', '电池', 2, '电池公司', 'C型电池', '1000V电池', '持久牌', '其他有关电池的信息', 5.00, 1099, '2021-04-22 17:47:27', '1970-01-01 08:00:00', '2021-04-21 14:58:17', 5, 1, 5, 1, 0, 'http://img.djosimon.top/2bb02a14b2404477b28f91a964bb5c99.jpg', '');
INSERT INTO `ems_equipment` VALUES (3, 'ELE10011', '电脑', 3, '阿里巴巴', 'E型服务器', 'CoreX100/RX10P', '速度牌', '其他有关服务器的信息', 9999.00, 9970, '2021-01-15 15:19:38', '2021-01-15 15:19:38', '2021-04-21 14:58:17', 100, 3, 103, 1, 0, 'http://img.djosimon.top/070b10df31af43068964a6c15028d284.jpg', '轻易不可使用');
INSERT INTO `ems_equipment` VALUES (6, 'codef8b1', '显微镜', 4, 'f8b公司2', 'f8型设备', 'f8b规格', 'f8b品牌', 'f8b51d其他参数', 67.00, 94824, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 12, 3, 103, 1, 0, 'http://img.djosimon.top/352f3a87b2064881afaa31b8a09ac530.jpg', 'f8b51da4-ac52-4048-82eb-286abf4fd2cb');
INSERT INTO `ems_equipment` VALUES (7, 'code69d2', '滴管', 5, '69d公司3', '69型设备', '69d规格', '69d品牌', '69db18其他参数', 0.12, 8, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 23, 1, 16, 1, 0, 'http://img.djosimon.top/21da8683dae44a8f92199c0070195fa6.jpg', '69db18b3-1026-4228-8764-ad3ecae93d6f');
INSERT INTO `ems_equipment` VALUES (8, 'code1543', '放大镜', 6, '154公司4', '15型设备', '154规格', '154品牌', '15482b其他参数', 0.30, 5, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 46, 2, 58, 1, 0, 'http://img.djosimon.top/a61c426ad16c4df39f9c517e7166a9d1.jpg', '15482b93-7a47-49e0-8a46-5728cefc73b5');
INSERT INTO `ems_equipment` VALUES (9, 'codec584', '地球仪', 7, 'c58公司5', 'c5型设备', 'c58规格', 'c58品牌', 'c58c21其他参数', 0.11, 3, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 38, 1, 100, 1, 0, 'http://img.djosimon.top/74a82794543e440a9534b2dd7dbd890a.jpg', 'c58c2131-f994-41da-ab29-5de66b4f506f');
INSERT INTO `ems_equipment` VALUES (10, 'code0915', '酒精灯', 8, '091公司6', '09型设备', '091规格', '091品牌', '091810其他参数', 0.17, 1, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 19, 1, 100, 1, 0, 'http://img.djosimon.top/4734c7a3d8514e96a159f5f877f596a1.jpg', '091810d3-495f-49c8-805d-bcce8d1cfade');
INSERT INTO `ems_equipment` VALUES (11, 'codeea56', 'nameea56', 1, 'ea5公司7', 'ea型设备', 'ea5规格', 'ea5品牌', 'ea534c其他参数', 0.27, 6, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 17, 5, 137, 3, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'ea534c5e-4792-4c0d-9d3b-e9e9867c2711');
INSERT INTO `ems_equipment` VALUES (13, 'codeb9c8', 'nameb9c8', 1, 'b9c公司9', 'b9型设备', 'b9c规格', 'b9c品牌', 'b9cbd3其他参数', 0.61, 5, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 30, 4, 48, 3, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'b9cbd3ec-c63c-43be-8ed0-c3b9df9f90ee');
INSERT INTO `ems_equipment` VALUES (14, 'codedee9', 'namedee9', 1, 'dee公司10', 'de型设备', 'dee规格', 'dee品牌', 'deee85其他参数', 0.07, 1, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 2, 2, 58, 3, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'deee85ea-27e4-4343-a80a-cbff794eb5b2');
INSERT INTO `ems_equipment` VALUES (15, 'code5db10', 'name5db10', 1, '5db公司11', '5d型设备', '5db规格', '5db品牌', '5db67d其他参数', 0.43, 8, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 33, 5, 212, 2, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '5db67dfe-6501-4211-9fc3-ead881ea9ee7');
INSERT INTO `ems_equipment` VALUES (16, 'code03611', 'name03611', 1, '036公司12', '03型设备', '036规格', '036品牌', '036165其他参数', 0.40, 3, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 2, 1, 26, 1, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '036165e9-3d1c-4ff5-8432-41c4cfb3c400');
INSERT INTO `ems_equipment` VALUES (17, 'code56412', 'name56412', 2, '564公司13', '56型设备', '564规格', '564品牌', '564b04其他参数', 0.38, 3, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 33, 2, 102, 4, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '564b04d0-26a2-4b75-bbf9-5b6d13105a24');
INSERT INTO `ems_equipment` VALUES (18, 'code4f413', 'name4f413', 2, '4f4公司14', '4f型设备', '4f4规格', '4f4品牌', '4f40b3其他参数', 0.93, 1, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 10, 2, 178, 2, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '4f40b3ed-bbb5-4811-a434-ef686052fa92');
INSERT INTO `ems_equipment` VALUES (19, 'code31d14', 'name31d14', 2, '31d公司15', '31型设备', '31d规格', '31d品牌', '31dea9其他参数', 0.90, 10, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 2, 4, 90, 2, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '31dea90a-5987-4dfa-8f11-205b8b8b8624');
INSERT INTO `ems_equipment` VALUES (20, 'code54c15', 'name54c15', 2, '54c公司16', '54型设备', '54c规格', '54c品牌', '54cec2其他参数', 0.20, 9, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 40, 1, 126, 3, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '54cec295-497e-4107-bd59-9ef4e73f2a90');
INSERT INTO `ems_equipment` VALUES (21, 'codef9116', 'namef9116', 2, 'f91公司17', 'f9型设备', 'f91规格', 'f91品牌', 'f910ae其他参数', 0.11, 10, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 2, 3, 53, 4, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'f910ae12-7c07-4176-88b1-d5db1764f537');
INSERT INTO `ems_equipment` VALUES (22, 'code03f17', 'name03f17', 2, '03f公司18', '03型设备', '03f规格', '03f品牌', '03f23d其他参数', 0.16, 1, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 14, 1, 68, 2, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '03f23d0a-131a-4db0-972d-eb2607fa3c1e');
INSERT INTO `ems_equipment` VALUES (23, 'code45618', 'name45618', 2, '456公司19', '45型设备', '456规格', '456品牌', '456c90其他参数', 0.68, 1, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 26, 1, 56, 1, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '456c909e-985a-442f-bc29-58ce009fe912');
INSERT INTO `ems_equipment` VALUES (24, 'code34219', 'name34219', 2, '342公司20', '34型设备', '342规格', '342品牌', '3421b3其他参数', 0.52, 2, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 24, 2, 156, 1, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '3421b388-1754-4d54-a986-b0de62d41700');
INSERT INTO `ems_equipment` VALUES (25, 'code7cd20', 'name7cd20', 2, '7cd公司21', '7c型设备', '7cd规格', '7cd品牌', '7cd4c1其他参数', 0.17, 9, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 41, 3, 89, 1, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '7cd4c102-3533-4faa-b8c5-6fe2a2665bb1');
INSERT INTO `ems_equipment` VALUES (26, 'code0b621', 'name0b621', 3, '0b6公司22', '0b型设备', '0b6规格', '0b6品牌', '0b6198其他参数', 0.63, 1, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 28, 3, 155, 1, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '0b6198a8-c1f8-4a27-9673-022a7a9fa357');
INSERT INTO `ems_equipment` VALUES (27, 'codeaed22', 'nameaed22', 3, 'aed公司23', 'ae型设备', 'aed规格', 'aed品牌', 'aede6e其他参数', 0.91, 2, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 24, 4, 90, 2, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'aede6eb8-686f-4c58-99d2-8efa8aed5a32');
INSERT INTO `ems_equipment` VALUES (28, 'code41b23', 'name41b23', 3, '41b公司24', '41型设备', '41b规格', '41b品牌', '41b518其他参数', 0.49, 10, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 8, 1, 168, 2, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '41b51883-b434-4e76-b878-2e8dbf45e542');
INSERT INTO `ems_equipment` VALUES (29, 'code1d624', 'name1d624', 3, '1d6公司25', '1d型设备', '1d6规格', '1d6品牌', '1d6387其他参数', 0.35, 5, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 37, 4, 146, 3, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '1d6387a1-1db6-4960-8ba7-8fd30692ea78');
INSERT INTO `ems_equipment` VALUES (30, 'code95825', 'name95825', 3, '958公司26', '95型设备', '958规格', '958品牌', '95864f其他参数', 0.68, 5, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 6, 1, 16, 2, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '95864ffb-359c-4087-b9f9-094107d26baf');
INSERT INTO `ems_equipment` VALUES (31, 'code90526', 'name90526', 3, '905公司27', '90型设备', '905规格', '905品牌', '905cf0其他参数', 0.46, 7, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 25, 5, 158, 2, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '905cf03f-478c-4328-b946-c20209687f1d');
INSERT INTO `ems_equipment` VALUES (32, 'codebb127', 'namebb127', 3, 'bb1公司28', 'bb型设备', 'bb1规格', 'bb1品牌', 'bb1a05其他参数', 0.11, 6, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 50, 5, 70, 2, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'bb1a05d3-d2bb-4cf8-a942-96eb30e1ebcd');
INSERT INTO `ems_equipment` VALUES (33, 'code1e328', 'name1e328', 3, '1e3公司29', '1e型设备', '1e3规格', '1e3品牌', '1e3a18其他参数', 0.76, 5, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 24, 2, 162, 3, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '1e3a1813-2e10-42cc-bf2b-a08168901a55');
INSERT INTO `ems_equipment` VALUES (34, 'code21829', 'name21829', 3, '218公司30', '21型设备', '218规格', '218品牌', '2186eb其他参数', 0.02, 1, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 22, 5, 3, 2, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '2186ebe9-37fb-41e3-a4ca-2367c4597c33');
INSERT INTO `ems_equipment` VALUES (35, 'code9c030', 'name9c030', 3, '9c0公司31', '9c型设备', '9c0规格', '9c0品牌', '9c0ffa其他参数', 0.84, 8, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 39, 3, 4, 3, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '9c0ffac3-37cc-4f24-be9e-dfa94bb867a8');
INSERT INTO `ems_equipment` VALUES (36, 'codebfa31', 'namebfa31', 3, 'bfa公司32', 'bf型设备', 'bfa规格', 'bfa品牌', 'bfa724其他参数', 0.57, 6, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 50, 3, 101, 2, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'bfa7249d-5cdb-4707-b498-b8aeff167799');
INSERT INTO `ems_equipment` VALUES (37, 'code52632', 'name52632', 3, '526公司33', '52型设备', '526规格', '526品牌', '5265e7其他参数', 0.53, 9, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 17, 4, 90, 3, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '5265e7c6-2b6b-4908-99da-82533021e610');
INSERT INTO `ems_equipment` VALUES (38, 'code3d533', 'name3d533', 3, '3d5公司34', '3d型设备', '3d5规格', '3d5品牌', '3d598d其他参数', 0.97, 4, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 40, 3, 89, 3, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '3d598d68-bbd2-4963-a058-20a3e9f9c1c6');
INSERT INTO `ems_equipment` VALUES (39, 'code91834', 'name91834', 3, '918公司35', '91型设备', '918规格', '918品牌', '918559其他参数', 0.19, 10, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 37, 2, 49, 4, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '91855904-5b48-48e1-b7be-18ead3b6d1ab');
INSERT INTO `ems_equipment` VALUES (40, 'code3e535', 'name3e535', 3, '3e5公司36', '3e型设备', '3e5规格', '3e5品牌', '3e5fe0其他参数', 0.05, 10, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 12, 1, 81, 3, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '3e5fe005-87c1-4000-932a-00897a5061d7');
INSERT INTO `ems_equipment` VALUES (41, 'codeef836', 'nameef836', 3, 'ef8公司37', 'ef型设备', 'ef8规格', 'ef8品牌', 'ef8eaf其他参数', 0.64, 3, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 26, 4, 78, 2, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'ef8eafac-53d3-4eeb-b2cc-72accabb1d27');
INSERT INTO `ems_equipment` VALUES (42, 'codea4537', 'namea4537', 3, 'a45公司38', 'a4型设备', 'a45规格', 'a45品牌', 'a4513a其他参数', 0.54, 7, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 2, 2, 102, 4, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'a4513a78-b616-446b-a5fa-3555c8b39076');
INSERT INTO `ems_equipment` VALUES (43, 'coded0238', 'named0238', 3, 'd02公司39', 'd0型设备', 'd02规格', 'd02品牌', 'd02fe9其他参数', 0.74, 3, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 40, 4, 90, 2, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'd02fe906-aece-465f-b81d-730c4c744689');
INSERT INTO `ems_equipment` VALUES (44, 'code5f539', 'name5f539', 3, '5f5公司40', '5f型设备', '5f5规格', '5f5品牌', '5f5f3e其他参数', 0.71, 4, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 24, 1, 126, 4, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '5f5f3ee9-19de-4ed6-b62c-f6d5034a331b');
INSERT INTO `ems_equipment` VALUES (45, 'code79b40', 'name79b40', 3, '79b公司41', '79型设备', '79b规格', '79b品牌', '79b61d其他参数', 0.65, 2, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 9, 2, 64, 4, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '79b61d6b-1b11-4da7-b83a-0bf34895bbd5');
INSERT INTO `ems_equipment` VALUES (46, 'code45541', 'name45541', 3, '455公司42', '45型设备', '455规格', '455品牌', '455b0a其他参数', 0.91, 8, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 22, 1, 63, 1, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '455b0af6-27ef-4294-8bff-364fb589bfb8');
INSERT INTO `ems_equipment` VALUES (47, 'code4eb42', 'name4eb42', 3, '4eb公司43', '4e型设备', '4eb规格', '4eb品牌', '4ebc0b其他参数', 0.29, 9, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 32, 2, 65, 1, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '4ebc0b86-c6d1-4f65-a216-797dbb935959');
INSERT INTO `ems_equipment` VALUES (48, 'codef6343', 'namef6343', 4, 'f63公司44', 'f6型设备', 'f63规格', 'f63品牌', 'f63f2e其他参数', 0.29, 7, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 4, 5, 45, 2, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'f63f2e7c-8085-42b0-bd02-4ed3bf7e257b');
INSERT INTO `ems_equipment` VALUES (49, 'coded4b44', 'named4b44', 4, 'd4b公司45', 'd4型设备', 'd4b规格', 'd4b品牌', 'd4b446其他参数', 0.51, 10, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 24, 5, 2, 4, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'd4b446aa-e579-4cca-a1ee-924bd43bd49f');
INSERT INTO `ems_equipment` VALUES (50, 'code8b345', 'name8b345', 4, '8b3公司46', '8b型设备', '8b3规格', '8b3品牌', '8b3e61其他参数', 0.75, 5, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 30, 5, 20, 3, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '8b3e6172-59d9-4a11-98f8-1622f0bb58e3');
INSERT INTO `ems_equipment` VALUES (51, 'codecc046', 'namecc046', 4, 'cc0公司47', 'cc型设备', 'cc0规格', 'cc0品牌', 'cc069f其他参数', 0.06, 2, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 33, 4, 138, 1, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'cc069fc5-571d-47ef-8369-f519cdff91df');
INSERT INTO `ems_equipment` VALUES (52, 'code67647', 'name67647', 4, '676公司48', '67型设备', '676规格', '676品牌', '67601a其他参数', 0.78, 8, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 20, 5, 36, 2, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '67601a5d-c9c7-4928-add0-51c8a3071e40');
INSERT INTO `ems_equipment` VALUES (53, 'code22348', 'name22348', 4, '223公司49', '22型设备', '223规格', '223品牌', '223d28其他参数', 0.21, 6, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 41, 5, 170, 1, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '223d282f-a73a-4329-a5fd-578544dc2906');
INSERT INTO `ems_equipment` VALUES (54, 'code49249', 'name49249', 4, '492公司50', '49型设备', '492规格', '492品牌', '4921c2其他参数', 0.91, 4, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 46, 5, 94, 3, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '4921c2f0-cfa6-46bf-b58f-1a84dae2e5c9');
INSERT INTO `ems_equipment` VALUES (55, 'code0fd50', 'name0fd50', 4, '0fd公司51', '0f型设备', '0fd规格', '0fd品牌', '0fd76e其他参数', 0.72, 6, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 27, 4, 163, 3, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '0fd76ed3-c009-4c11-a7b0-ee7b1a90a4c7');
INSERT INTO `ems_equipment` VALUES (56, 'codeb0051', 'nameb0051', 4, 'b00公司52', 'b0型设备', 'b00规格', 'b00品牌', 'b0083f其他参数', 0.76, 2, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 44, 3, 148, 1, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'b0083fba-029f-45a3-8f41-710fac0b8c48');
INSERT INTO `ems_equipment` VALUES (60, 'code95555', 'name95555', 4, '955公司56', '95型设备', '955规格', '955品牌', '955907其他参数', 0.80, 9, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 45, 1, 63, 4, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '95590736-5d35-4555-b7ab-e4bfc544b041');
INSERT INTO `ems_equipment` VALUES (61, 'code0be56', 'name0be56', 4, '0be公司57', '0b型设备', '0be规格', '0be品牌', '0be7ce其他参数', 0.07, 2, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 17, 1, 160, 4, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '0be7ce30-a1c5-4a91-a0c1-86eeaecb747a');
INSERT INTO `ems_equipment` VALUES (62, 'code5cb57', 'name5cb57', 4, '5cb公司58', '5c型设备', '5cb规格', '5cb品牌', '5cbed8其他参数', 0.30, 5, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 14, 1, 17, 1, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '5cbed837-db8d-4390-8023-c6f122ef3cd4');
INSERT INTO `ems_equipment` VALUES (63, 'codeb4d58', 'nameb4d58', 4, 'b4d公司59', 'b4型设备', 'b4d规格', 'b4d品牌', 'b4d330其他参数', 0.71, 2, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 44, 5, 3, 4, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'b4d33076-f635-43ac-95f0-bc828cda4565');
INSERT INTO `ems_equipment` VALUES (64, 'code69559', 'name69559', 4, '695公司60', '69型设备', '695规格', '695品牌', '695347其他参数', 0.51, 10, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 32, 5, 125, 2, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '6953474c-af10-4731-b9e8-261f340bf0ab');
INSERT INTO `ems_equipment` VALUES (65, 'codeeaf60', 'nameeaf60', 4, 'eaf公司61', 'ea型设备', 'eaf规格', 'eaf品牌', 'eafcb7其他参数', 0.26, 4, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 10, 4, 76, 2, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'eafcb748-f5a0-47cd-a6ac-63a46e1f56bf');
INSERT INTO `ems_equipment` VALUES (66, 'code16061', 'name16061', 4, '160公司62', '16型设备', '160规格', '160品牌', '1602b9其他参数', 0.50, 4, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 45, 2, 65, 2, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '1602b99d-4fab-4590-b1fe-6bc9bec4f5d3');
INSERT INTO `ems_equipment` VALUES (67, 'codea8f62', 'namea8f62', 4, 'a8f公司63', 'a8型设备', 'a8f规格', 'a8f品牌', 'a8f0cc其他参数', 0.47, 10, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 31, 4, 85, 2, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'a8f0ccd7-5b9b-4d4b-abb4-174cd24f39ea');
INSERT INTO `ems_equipment` VALUES (68, 'codead963', 'namead963', 4, 'ad9公司64', 'ad型设备', 'ad9规格', 'ad9品牌', 'ad9e59其他参数', 0.69, 2, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 11, 2, 156, 1, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'ad9e59d2-da6a-4f09-9e35-7ef5c475aaf6');
INSERT INTO `ems_equipment` VALUES (69, 'code35564', 'name35564', 4, '355公司65', '35型设备', '355规格', '355品牌', '3553b0其他参数', 0.71, 10, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 3, 1, 117, 1, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '3553b072-3925-4295-a54a-24d22af794a6');
INSERT INTO `ems_equipment` VALUES (71, 'codec4e66', 'namec4e66', 5, 'c4e公司67', 'c4型设备', 'c4e规格', 'c4e品牌', 'c4e144其他参数', 0.74, 9, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 18, 1, 159, 1, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'c4e1443f-1c9b-42d5-bf53-c0f3eb87153d');
INSERT INTO `ems_equipment` VALUES (72, 'code18467', 'name18467', 5, '184公司68', '18型设备', '184规格', '184品牌', '184029其他参数', 0.10, 1, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 45, 4, 28, 2, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '1840294f-2b35-433a-94c9-b43e62c82afe');
INSERT INTO `ems_equipment` VALUES (73, 'codecb668', 'namecb668', 5, 'cb6公司69', 'cb型设备', 'cb6规格', 'cb6品牌', 'cb6d07其他参数', 0.66, 5, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 44, 4, 28, 1, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'cb6d075a-c919-4f4d-b4e9-c2f1b666df1a');
INSERT INTO `ems_equipment` VALUES (74, 'code5e169', 'name5e169', 5, '5e1公司70', '5e型设备', '5e1规格', '5e1品牌', '5e134b其他参数', 0.38, 8, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 40, 4, 78, 4, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '5e134b97-eba5-415c-9f14-4e0bd0f8656c');
INSERT INTO `ems_equipment` VALUES (75, 'code94e70', 'name94e70', 5, '94e公司71', '94型设备', '94e规格', '94e品牌', '94e41b其他参数', 0.59, 7, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 2, 1, 56, 2, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '94e41b05-b26e-436d-9ffa-95e7db123109');
INSERT INTO `ems_equipment` VALUES (76, 'code1b471', 'name1b471', 6, '1b4公司72', '1b型设备', '1b4规格', '1b4品牌', '1b4526其他参数', 0.31, 7, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 12, 5, 216, 2, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '1b45261a-51ad-49d6-a425-354c5a7e72a7');
INSERT INTO `ems_equipment` VALUES (77, 'code10372', 'name10372', 6, '103公司73', '10型设备', '103规格', '103品牌', '10310e其他参数', 0.58, 4, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 30, 5, 86, 2, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '10310edd-1ea3-4154-ba6e-071aa3617a57');
INSERT INTO `ems_equipment` VALUES (78, 'codeb1273', 'nameb1273', 6, 'b12公司74', 'b1型设备', 'b12规格', 'b12品牌', 'b12629其他参数', 0.81, 4, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 24, 4, 146, 3, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'b126291b-2790-438e-a51c-609f9df49715');
INSERT INTO `ems_equipment` VALUES (79, 'codef4d74', 'namef4d74', 6, 'f4d公司75', 'f4型设备', 'f4d规格', 'f4d品牌', 'f4d907其他参数', 0.79, 7, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 23, 4, 133, 4, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'f4d907be-9338-40c1-a599-7e74429105fe');
INSERT INTO `ems_equipment` VALUES (81, 'code26076', 'name26076', 6, '260公司77', '26型设备', '260规格', '260品牌', '2600ea其他参数', 0.95, 7, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 17, 1, 67, 2, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '2600eade-2430-4af2-85f0-d00f82a647dc');
INSERT INTO `ems_equipment` VALUES (82, 'code1fe77', 'name1fe77', 6, '1fe公司78', '1f型设备', '1fe规格', '1fe品牌', '1fe063其他参数', 0.25, 5, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 18, 5, 137, 2, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '1fe06320-9601-4c19-9b0d-50ee5cbeb25f');
INSERT INTO `ems_equipment` VALUES (83, 'coded8f78', 'named8f78', 6, 'd8f公司79', 'd8型设备', 'd8f规格', 'd8f品牌', 'd8fd96其他参数', 0.65, 5, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 48, 3, 60, 1, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'd8fd9635-dd65-48ff-bac1-b51ba0047da1');
INSERT INTO `ems_equipment` VALUES (84, 'code20b79', 'name20b79', 6, '20b公司80', '20型设备', '20b规格', '20b品牌', '20bb99其他参数', 0.71, 2, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 26, 4, 138, 4, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '20bb9908-a80c-474d-8726-025ac4e68142');
INSERT INTO `ems_equipment` VALUES (85, 'code95580', 'name95580', 6, '955公司81', '95型设备', '955规格', '955品牌', '955cb8其他参数', 0.82, 2, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 2, 3, 148, 2, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '955cb833-6247-4545-96db-25981c366943');
INSERT INTO `ems_equipment` VALUES (86, 'codee0081', 'namee0081', 6, 'e00公司82', 'e0型设备', 'e00规格', 'e00品牌', 'e00fef其他参数', 0.57, 1, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 22, 2, 58, 3, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'e00fefef-53ae-49d3-be0d-6dcb656b0d2d');
INSERT INTO `ems_equipment` VALUES (87, 'code94182', 'name94182', 6, '941公司83', '94型设备', '941规格', '941品牌', '941d00其他参数', 0.82, 7, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 21, 5, 209, 1, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '941d0074-d4e8-443d-afac-5ffdd35fe0ed');
INSERT INTO `ems_equipment` VALUES (89, 'codef9784', 'namef9784', 6, 'f97公司85', 'f9型设备', 'f97规格', 'f97品牌', 'f97361其他参数', 0.52, 5, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 37, 1, 25, 4, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'f97361b7-7b93-47c6-be7e-139b63d4bc00');
INSERT INTO `ems_equipment` VALUES (92, 'codecb987', 'namecb987', 6, 'cb9公司88', 'cb型设备', 'cb9规格', 'cb9品牌', 'cb968f其他参数', 0.67, 8, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 21, 4, 57, 1, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'cb968fb9-284e-4c61-ad88-cc92728a6dbe');
INSERT INTO `ems_equipment` VALUES (93, 'code6a288', 'name6a288', 6, '6a2公司89', '6a型设备', '6a2规格', '6a2品牌', '6a2da3其他参数', 0.20, 8, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 17, 5, 217, 4, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '6a2da326-96d7-4cd9-bd41-d8211896ca0e');
INSERT INTO `ems_equipment` VALUES (94, 'codecbb89', 'namecbb89', 6, 'cbb公司90', 'cb型设备', 'cbb规格', 'cbb品牌', 'cbb8fa其他参数', 0.45, 5, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 1, 3, 53, 3, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'cbb8fa97-aa36-4680-a99e-30ae3c07aa46');
INSERT INTO `ems_equipment` VALUES (96, 'codea7a91', 'namea7a91', 6, 'a7a公司92', 'a7型设备', 'a7a规格', 'a7a品牌', 'a7a00e其他参数', 0.46, 5, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 33, 1, 126, 4, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'a7a00e27-9460-405a-9cbf-2f8b2952ca17');
INSERT INTO `ems_equipment` VALUES (97, 'code14e92', 'name14e92', 7, '14e公司93', '14型设备', '14e规格', '14e品牌', '14e110其他参数', 0.54, 4, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 42, 2, 107, 2, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '14e11022-9936-4f0a-8f23-a42292e6979c');
INSERT INTO `ems_equipment` VALUES (102, 'codeffe97', 'nameffe97', 7, 'ffe公司98', 'ff型设备', 'ffe规格', 'ffe品牌', 'ffe340其他参数', 0.02, 3, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 4, 1, 19, 3, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'ffe340a0-b53e-4949-bba5-392fb23f345e');
INSERT INTO `ems_equipment` VALUES (103, 'codef1d98', 'namef1d98', 7, 'f1d公司99', 'f1型设备', 'f1d规格', 'f1d品牌', 'f1d437其他参数', 0.22, 1, '2021-01-15 15:40:50', '2021-01-15 15:40:50', '2021-04-21 14:58:17', 48, 5, 172, 2, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'f1d4371a-f5a3-445a-889a-0815afd296e7');
INSERT INTO `ems_equipment` VALUES (106, 'codef4c106', 'namef4c1066', 7, 'f4c公司107', 'f4型设备', 'f4c规格', 'f4c品牌', 'f4c6dc其他参数', 0.44, 66, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 13, 5, 54, 2, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'f4c6dccc-91a0-4efd-8b15-6d212b0e069f');
INSERT INTO `ems_equipment` VALUES (107, 'code602107', 'name602107', 7, '602公司108', '60型设备', '602规格', '602品牌', '602c08其他参数', 0.66, 2, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 14, 3, 175, 2, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '602c0898-a30c-44aa-ac5a-d4fb78c21ed5');
INSERT INTO `ems_equipment` VALUES (109, 'code734109', 'name734109', 7, '734公司110', '73型设备', '734规格', '734品牌', '7345ac其他参数', 0.81, 10, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 5, 3, 148, 3, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '7345ac9d-4ae9-44ef-bc77-a46325506c3f');
INSERT INTO `ems_equipment` VALUES (113, 'code4e2113', 'name4e2113', 7, '4e2公司114', '4e型设备', '4e2规格', '4e2品牌', '4e2330其他参数', 0.33, 8, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 41, 5, 129, 4, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '4e23308f-2527-4891-ac92-eb9185ba8a9d');
INSERT INTO `ems_equipment` VALUES (114, 'code957114', 'name957114', 7, '957公司115', '95型设备', '957规格', '957品牌', '957a3a其他参数', 0.36, 9, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 4, 5, 165, 1, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '957a3ae8-1351-4127-99c5-820737461831');
INSERT INTO `ems_equipment` VALUES (119, 'code971119', 'name971119', 7, '971公司120', '97型设备', '971规格', '971品牌', '971c17其他参数', 0.35, 10, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 24, 1, 27, 1, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '971c179e-5bca-4536-9e33-5c42fd24b078');
INSERT INTO `ems_equipment` VALUES (122, 'codea50122', 'namea50122', 7, 'a50公司123', 'a5型设备', 'a50规格', 'a50品牌', 'a5057b其他参数', 0.69, 5, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 25, 1, 37, 1, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'a5057b8f-430d-4788-9782-505e443fd8ff');
INSERT INTO `ems_equipment` VALUES (124, 'codec55124', 'namec55124', 7, 'c55公司125', 'c5型设备', 'c55规格', 'c55品牌', 'c5586f其他参数', 0.18, 2, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 9, 4, 143, 3, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'c5586fba-f66a-4222-938f-69c50d8e4ddf');
INSERT INTO `ems_equipment` VALUES (125, 'code05f125', 'name05f125', 8, '05f公司126', '05型设备', '05f规格', '05f品牌', '05f7dd其他参数', 0.95, 9, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 34, 2, 102, 4, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '05f7dd83-bb43-4cd6-a692-e66258d2a96c');
INSERT INTO `ems_equipment` VALUES (127, 'codecef127', 'namecef127', 8, 'cef公司128', 'ce型设备', 'cef规格', 'cef品牌', 'cef0b4其他参数', 0.99, 4, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 43, 4, 143, 3, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'cef0b427-6357-411f-be55-2fd1c5c5c5d8');
INSERT INTO `ems_equipment` VALUES (130, 'codece7130', 'namece7130', 1, 'ce7公司131', 'ce型设备', 'ce7规格', 'ce7品牌', 'ce753b其他参数', 0.36, 2, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 15, 5, 88, 3, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'ce753bbc-54c7-4650-adb5-8e6968f7edaa');
INSERT INTO `ems_equipment` VALUES (132, 'codeca6132', 'nameca6132', 1, 'ca6公司133', 'ca型设备', 'ca6规格', 'ca6品牌', 'ca64df其他参数', 0.09, 1, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 36, 1, 81, 1, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'ca64dfa9-fb03-4474-bf4e-d59a884e7ad1');
INSERT INTO `ems_equipment` VALUES (134, 'code075134', 'name075134', 1, '075公司135', '07型设备', '075规格', '075品牌', '0757c2其他参数', 0.96, 2, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 43, 1, 68, 4, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '0757c231-689f-4f0d-a7ee-fb7c718430a4');
INSERT INTO `ems_equipment` VALUES (135, 'codefba135', 'namefba135', 1, 'fba公司136', 'fb型设备', 'fba规格', 'fba品牌', 'fba015其他参数', 0.65, 10, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 4, 1, 87, 1, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'fba0154d-cdd6-445e-a137-6f7de4559e61');
INSERT INTO `ems_equipment` VALUES (136, 'codefb0136', 'namefb0136', 1, 'fb0公司137', 'fb型设备', 'fb0规格', 'fb0品牌', 'fb0bc3其他参数', 0.17, 3, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 36, 3, 89, 4, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'fb0bc3b8-d360-4c02-b585-edb617ef79cf');
INSERT INTO `ems_equipment` VALUES (137, 'codea01137', 'namea01137', 1, 'a01公司138', 'a0型设备', 'a01规格', 'a01品牌', 'a017a7其他参数', 0.32, 4, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 38, 1, 80, 4, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'a017a713-c089-47e1-ad43-57d9db77925d');
INSERT INTO `ems_equipment` VALUES (138, 'code3d6138', 'name3d6138', 8, '3d6公司139', '3d型设备', '3d6规格', '3d6品牌', '3d65ef其他参数', 0.68, 10, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 14, 1, 47, 4, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '3d65ef2c-9903-4e42-8d0c-8fd2c2e757ae');
INSERT INTO `ems_equipment` VALUES (139, 'codeee9139', 'nameee9139', 8, 'ee9公司140', 'ee型设备', 'ee9规格', 'ee9品牌', 'ee9ba3其他参数', 0.25, 8, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 13, 5, 153, 3, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'ee9ba38f-d733-46e1-9a52-079b4593fbf7');
INSERT INTO `ems_equipment` VALUES (140, 'code7b4140', 'name7b4140', 8, '7b4公司141', '7b型设备', '7b4规格', '7b4品牌', '7b4d2a其他参数', 0.91, 9, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 49, 2, 34, 3, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '7b4d2aa5-23d8-4152-beee-567cae84eb0a');
INSERT INTO `ems_equipment` VALUES (141, 'code7ee141', 'name7ee141', 7, '7ee公司142', '7e型设备', '7ee规格', '7ee品牌', '7ee69c其他参数', 0.55, 5, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 28, 1, 126, 2, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '7ee69cb0-1da2-44a8-b896-24521b83c10b');
INSERT INTO `ems_equipment` VALUES (142, 'codefbd142', 'namefbd142', 7, 'fbd公司143', 'fb型设备', 'fbd规格', 'fbd品牌', 'fbdb6e其他参数', 0.95, 9, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 50, 3, 51, 2, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'fbdb6ec2-599b-4016-be17-69c7cb9654a8');
INSERT INTO `ems_equipment` VALUES (143, 'code992143', 'name992143', 7, '992公司144', '99型设备', '992规格', '992品牌', '992ff7其他参数', 0.27, 7, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 45, 3, 53, 1, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '992ff7ad-6bb4-4675-ac58-1d00cf280891');
INSERT INTO `ems_equipment` VALUES (144, 'code344144', 'name344144', 7, '344公司145', '34型设备', '344规格', '344品牌', '344673其他参数', 0.47, 5, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 20, 1, 87, 3, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '344673ee-d6bc-479a-b3e3-9579bc5b2ad8');
INSERT INTO `ems_equipment` VALUES (145, 'code5f5145', 'name5f5145', 8, '5f5公司146', '5f型设备', '5f5规格', '5f5品牌', '5f5d64其他参数', 0.52, 2, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 32, 4, 77, 1, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '5f5d64de-5253-4e16-8f24-562d774a7269');
INSERT INTO `ems_equipment` VALUES (146, 'codeafb146', 'nameafb146', 8, 'afb公司147', 'af型设备', 'afb规格', 'afb品牌', 'afb28b其他参数', 0.62, 6, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 36, 4, 5, 4, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'afb28b55-286b-4740-a3cb-8747531e81c6');
INSERT INTO `ems_equipment` VALUES (147, 'codeef7147', 'nameef7147', 8, 'ef7公司148', 'ef型设备', 'ef7规格', 'ef7品牌', 'ef750c其他参数', 0.51, 2, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 5, 3, 51, 3, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'ef750ca7-9cb1-47fd-9003-f9e84fe32d10');
INSERT INTO `ems_equipment` VALUES (148, 'code963148', 'name963148', 8, '963公司149', '96型设备', '963规格', '963品牌', '963aa2其他参数', 0.89, 10, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 12, 5, 96, 1, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '963aa2b3-743c-44c6-b2d7-dc1a1f9c3951');
INSERT INTO `ems_equipment` VALUES (152, 'code3e8152', 'name3e8152', 8, '3e8公司153', '3e型设备', '3e8规格', '3e8品牌', '3e8d2d其他参数', 0.69, 7, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 24, 1, 25, 5, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '3e8d2de6-4d60-45af-866c-15e0a88e66db');
INSERT INTO `ems_equipment` VALUES (153, 'code15d153', 'name15d153', 1, '15d公司154', '15型设备', '15d规格', '15d品牌', '15dc29其他参数', 0.44, 3, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 16, 4, 57, 1, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '15dc29e9-091d-4f7a-bf78-a00e6976ae59');
INSERT INTO `ems_equipment` VALUES (154, 'code72d154', 'name72d154', 1, '72d公司155', '72型设备', '72d规格', '72d品牌', '72db0a其他参数', 0.31, 8, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 49, 5, 113, 1, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '72db0a8e-5199-42d5-a421-6175cd1d61c8');
INSERT INTO `ems_equipment` VALUES (155, 'codee3c155', 'namee3c155', 8, 'e3c公司156', 'e3型设备', 'e3c规格', 'e3c品牌', 'e3c59e其他参数', 0.22, 1, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 50, 2, 34, 4, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'e3c59e59-e8cb-4fd6-a4eb-9f5f8b61b221');
INSERT INTO `ems_equipment` VALUES (157, 'code47b157', 'name47b157', 8, '47b公司158', '47型设备', '47b规格', '47b品牌', '47b20a其他参数', 0.84, 1, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 6, 2, 136, 3, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '47b20a80-0ab5-4593-ba5a-8aa3bb01a8d6');
INSERT INTO `ems_equipment` VALUES (158, 'code41d158', '一五八', 8, '41d公司159', '41型设备', '41d规格', '41d品牌', '41d118其他参数', 0.54, 8, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 41, 5, 149, 4, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '41d11899-cb5a-4fa5-a0fc-70bdc6fe1750');
INSERT INTO `ems_equipment` VALUES (159, 'codece4159', 'namece4159', 8, 'ce4公司160', 'ce型设备', 'ce4规格', 'ce4品牌', 'ce4b65其他参数', 0.91, 2, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 49, 1, 67, 2, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'ce4b6584-192e-4b5d-93b8-0c8e879c5cd4');
INSERT INTO `ems_equipment` VALUES (160, 'codeaac160', 'nameaac160', 5, 'aac公司161', 'aa型设备', 'aac规格', 'aac品牌', 'aaca75其他参数', 0.04, 6, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 50, 2, 162, 3, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'aaca75c1-d357-4f81-a9df-1c29e8046e56');
INSERT INTO `ems_equipment` VALUES (161, 'code915161', 'name915161', 5, '915公司162', '91型设备', '915规格', '915品牌', '915d35其他参数', 0.92, 3, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 3, 1, 126, 2, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '915d3546-0837-42f3-bab6-8055a1be9db9');
INSERT INTO `ems_equipment` VALUES (162, 'codeb9a162', 'nameb9a162', 5, 'b9a公司163', 'b9型设备', 'b9a规格', 'b9a品牌', 'b9ae12其他参数', 0.75, 10, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 37, 3, 4, 3, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'b9ae121d-c267-4a23-97e5-7c73681cc75c');
INSERT INTO `ems_equipment` VALUES (163, 'code228163', 'name228163', 5, '228公司164', '22型设备', '228规格', '228品牌', '22870f其他参数', 0.78, 6, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 2, 1, 25, 1, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '22870f03-0fc4-44b3-8043-dba48e19d129');
INSERT INTO `ems_equipment` VALUES (164, 'code0cf164', 'name0cf164', 5, '0cf公司165', '0c型设备', '0cf规格', '0cf品牌', '0cf6ed其他参数', 0.19, 3, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 6, 2, 58, 2, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '0cf6ed07-a63f-43f5-afbe-29a3049ca44f');
INSERT INTO `ems_equipment` VALUES (165, 'codea54165', 'namea54165', 5, 'a54公司166', 'a5型设备', 'a54规格', 'a54品牌', 'a5480d其他参数', 0.40, 6, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 41, 3, 53, 3, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'a5480d75-5c2e-4a6e-ae9c-42abd8f67fe5');
INSERT INTO `ems_equipment` VALUES (166, 'code4dd166', 'name4dd166', 5, '4dd公司167', '4d型设备', '4dd规格', '4dd品牌', '4dd4d1其他参数', 0.69, 7, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 16, 5, 171, 1, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '4dd4d1cd-2da7-451c-a9f6-5abe327a5458');
INSERT INTO `ems_equipment` VALUES (167, 'codee6d167', 'namee6d167', 5, 'e6d公司168', 'e6型设备', 'e6d规格', 'e6d品牌', 'e6d799其他参数', 0.92, 5, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 42, 4, 163, 3, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'e6d7998f-2841-4042-a8b6-e970250aaa5a');
INSERT INTO `ems_equipment` VALUES (168, 'codeed3168', 'nameed3168', 5, 'ed3公司169', 'ed型设备', 'ed3规格', 'ed3品牌', 'ed39a2其他参数', 0.33, 5, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 15, 1, 37, 1, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'ed39a2b4-a7ca-47cc-8d09-9e37176044ca');
INSERT INTO `ems_equipment` VALUES (169, 'code70d169', 'name70d169', 5, '70d公司170', '70型设备', '70d规格', '70d品牌', '70d6e7其他参数', 0.36, 3, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 9, 5, 158, 1, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '70d6e7ce-cca6-4b93-823f-ba5727ecbe2f');
INSERT INTO `ems_equipment` VALUES (172, 'coded88172', 'named88172', 8, 'd88公司173', 'd8型设备', 'd88规格', 'd88品牌', 'd88037其他参数', 0.75, 10, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 36, 4, 157, 1, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'd88037bf-a79b-4ffe-9ea7-3c0a5d5f5b27');
INSERT INTO `ems_equipment` VALUES (173, 'codeb0e173', 'nameb0e173', 8, 'b0e公司174', 'b0型设备', 'b0e规格', 'b0e品牌', 'b0e3cd其他参数', 0.94, 8, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 36, 3, 155, 2, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'b0e3cd2f-3f16-4cd2-9410-0856cec6ca24');
INSERT INTO `ems_equipment` VALUES (174, 'code0cd174', 'name0cd174', 6, '0cd公司175', '0c型设备', '0cd规格', '0cd品牌', '0cdd3a其他参数', 0.25, 4, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 15, 5, 164, 3, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '0cdd3a44-c5e7-49d7-916a-948789a65504');
INSERT INTO `ems_equipment` VALUES (175, 'code8ca175', 'name8ca175', 6, '8ca公司176', '8c型设备', '8ca规格', '8ca品牌', '8ca838其他参数', 0.71, 6, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 30, 4, 146, 3, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '8ca838d3-621e-41ac-ab19-043df4c816c0');
INSERT INTO `ems_equipment` VALUES (176, 'codee49176', 'namee49176', 6, 'e49公司177', 'e4型设备', 'e49规格', 'e49品牌', 'e49cbd其他参数', 0.43, 7, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 47, 5, 165, 2, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'e49cbde5-8e88-4f1e-9349-f3c9eb88745c');
INSERT INTO `ems_equipment` VALUES (177, 'code63b177', 'name63b177', 2, '63b公司178', '63型设备', '63b规格', '63b品牌', '63bb3e其他参数', 0.06, 60, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 11, 4, 157, 4, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '63bb3e4a-f625-4c47-b39f-477a31442f9b');
INSERT INTO `ems_equipment` VALUES (178, 'code569178', 'name569178', 2, '569公司179', '56型设备', '569规格', '569品牌', '5693d1其他参数', 0.87, 10, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 39, 1, 160, 1, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '5693d1a1-8eb0-465e-a283-29509b1a256e');
INSERT INTO `ems_equipment` VALUES (179, 'code304179', 'name304179', 2, '304公司180', '30型设备', '304规格', '304品牌', '304e03其他参数', 0.78, 7, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 11, 4, 138, 4, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '304e03e9-0a48-4a51-9e93-1cdb87af119d');
INSERT INTO `ems_equipment` VALUES (180, 'code1f3180', 'name1f3180', 2, '1f3公司181', '1f型设备', '1f3规格', '1f3品牌', '1f384a其他参数', 0.83, 3, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 49, 4, 77, 4, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '1f384a56-6105-44d8-92ec-5de0fdc9c0c1');
INSERT INTO `ems_equipment` VALUES (181, 'codee8e181', 'namee8e181', 2, 'e8e公司182', 'e8型设备', 'e8e规格', 'e8e品牌', 'e8ee05其他参数', 0.47, 8, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 31, 3, 147, 1, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'e8ee0559-8b75-4f35-8908-6bd94f43c83d');
INSERT INTO `ems_equipment` VALUES (183, 'code43e183', 'name43e183', 2, '43e公司184', '43型设备', '43e规格', '43e品牌', '43ecb0其他参数', 0.79, 10, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 3, 4, 143, 1, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '43ecb0bb-a2e1-4f84-a60e-bc059088ea27');
INSERT INTO `ems_equipment` VALUES (184, 'codee37184', 'namee37184', 2, 'e37公司185', 'e3型设备', 'e37规格', 'e37品牌', 'e3714a其他参数', 0.93, 9, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 38, 4, 57, 1, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'e3714a1d-cc84-4763-bf74-0934b9a37508');
INSERT INTO `ems_equipment` VALUES (185, 'code44b185', 'name44b185', 2, '44b公司186', '44型设备', '44b规格', '44b品牌', '44ba27其他参数', 0.81, 2, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 14, 2, 178, 4, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '44ba2795-5149-48eb-b0c0-2f4d083ee48d');
INSERT INTO `ems_equipment` VALUES (186, 'code69c186', 'name69c186', 2, '69c公司187', '69型设备', '69c规格', '69c品牌', '69c250其他参数', 0.43, 5, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 27, 3, 147, 4, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '69c2502a-282b-4455-bb21-42ba6fc6384c');
INSERT INTO `ems_equipment` VALUES (187, 'code5eb187', 'name5eb187', 2, '5eb公司188', '5e型设备', '5eb规格', '5eb品牌', '5eb853其他参数', 0.53, 4, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 20, 1, 81, 2, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '5eb853b1-b6a1-4042-ab94-51df366ab912');
INSERT INTO `ems_equipment` VALUES (188, 'code96d188', 'name96d188', 2, '96d公司189', '96型设备', '96d规格', '96d品牌', '96dfda其他参数', 0.08, 9, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 5, 2, 72, 4, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '96dfda19-2f72-440a-b8e6-0669e1a7de5e');
INSERT INTO `ems_equipment` VALUES (191, 'code52e191', 'name52e191', 2, '52e公司192', '52型设备', '52e规格', '52e品牌', '52e7f1其他参数', 0.53, 9, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 49, 5, 86, 3, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '52e7f167-72e6-4791-901a-93b7b2ed2e25');
INSERT INTO `ems_equipment` VALUES (192, 'code62d192', 'name62d192', 2, '62d公司193', '62型设备', '62d规格', '62d品牌', '62dcbd其他参数', 0.14, 10, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 27, 2, 98, 1, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '62dcbdcb-ca93-4a24-9483-b1554a626ab3');
INSERT INTO `ems_equipment` VALUES (196, 'code86c196', 'name86c196', 2, '86c公司197', '86型设备', '86c规格', '86c品牌', '86c6f9其他参数', 0.47, 3, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 9, 5, 125, 1, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '86c6f94b-3f08-46df-a07a-8209cc57776c');
INSERT INTO `ems_equipment` VALUES (197, 'codee1e197', 'namee1e197', 6, 'e1e公司198', 'e1型设备', 'e1e规格', 'e1e品牌', 'e1e261其他参数', 0.08, 8, '2021-01-15 15:41:49', '2021-01-15 15:41:49', '2021-04-21 14:58:17', 41, 5, 79, 3, 0, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'e1e261cb-3c54-4f20-9b20-7ecec3b43970');
INSERT INTO `ems_equipment` VALUES (218, 'CODEDJOSIMON', 'DJOSIMON', 1, '', '', '', '', '', 66.90, 10, NULL, NULL, '2021-04-21 14:58:17', NULL, 3, 103, 1, NULL, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '无');
INSERT INTO `ems_equipment` VALUES (219, 'storageTime', '入库时间', 8, '', '', '', '', '', 99.90, 100, NULL, NULL, '2021-04-21 14:58:17', NULL, 3, 103, 1, NULL, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '查看设备入库时间是否正确');
INSERT INTO `ems_equipment` VALUES (220, 'RUKUSHIJIAN', '入库时间2', 8, '', '', '', '', '', 66.60, 50, NULL, NULL, '2021-04-21 14:58:17', NULL, 3, 103, 1, NULL, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '');
INSERT INTO `ems_equipment` VALUES (221, 'SHIQUWENTI', '时区问题', 8, '', '', '', '', '', 11.10, 10, NULL, NULL, '2021-04-21 14:58:17', NULL, 3, 103, 1, NULL, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '');
INSERT INTO `ems_equipment` VALUES (222, 'SHIQU', '时区', 5, '', '', '', '', '', 12.50, 60, NULL, NULL, '2021-04-21 14:58:17', NULL, 3, 103, 1, NULL, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '');
INSERT INTO `ems_equipment` VALUES (223, 'normalEQU', '正常添加一个设备', 8, '', '', '', '', '', 12.50, 6, '2021-04-30 00:00:00', '2021-04-30 00:00:00', '2021-04-21 14:58:17', NULL, 3, 103, 1, NULL, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '');
INSERT INTO `ems_equipment` VALUES (224, 'CHANGE99', '设备CG99', 1, '九九', '九九', '九九', '九九', '', 9.90, 11, '2021-04-22 16:58:55', '2021-04-22 16:58:55', '2021-04-21 14:58:17', 999, 1, 1, 5, NULL, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '99999');
INSERT INTO `ems_equipment` VALUES (233, 'haocai', '耗材', 8, '', '', '', '', '', 11.50, 9940, NULL, NULL, '2021-05-04 12:16:19', NULL, 3, 103, 1, NULL, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '添加设备，图表随即发生改变。');
INSERT INTO `ems_equipment` VALUES (234, 'addBarEqu', '添加BarEqu', 2, '', '', '', '', '', 23.40, 10, NULL, NULL, '2021-05-04 14:28:59', NULL, 1, 1, 1, NULL, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '');
INSERT INTO `ems_equipment` VALUES (235, 'JIAOSHOUJIA', '脚手架', 1, '', '', '', '', '', 155.00, 0, NULL, NULL, '2021-05-05 14:30:42', NULL, 5, 2, 1, NULL, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', '无');
INSERT INTO `ems_equipment` VALUES (236, 'qwertyui', 'wertyuhgfd', 2, '', '', '', '', '', 123.00, 123, NULL, NULL, '2021-05-06 22:24:17', NULL, 1, 1, 1, NULL, 'http://img.djosimon.top/4524182b8b494a37ade4e0cbb2eac1cb.jpg', 'asegrhdjvhj');

-- ----------------------------
-- Table structure for ems_log
-- ----------------------------
DROP TABLE IF EXISTS `ems_log`;
CREATE TABLE `ems_log`  (
  `id` int(0) NOT NULL AUTO_INCREMENT COMMENT '日志id',
  `operate` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '用户的具体操作',
  `operate_time` datetime(0) DEFAULT NULL COMMENT '执行此操作的时间',
  `operater` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '操作人',
  `operand` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '操作对象',
  `room_id` int(0) DEFAULT NULL COMMENT '日志属于哪个实践室',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 202 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of ems_log
-- ----------------------------
INSERT INTO `ems_log` VALUES (1, '用户修改密码', '2021-04-27 22:39:58', 'sadmin6', 'sadmin6', NULL);
INSERT INTO `ems_log` VALUES (2, '用户修改密码', '2021-04-27 22:40:45', 'visitor6', 'visitor6', NULL);
INSERT INTO `ems_log` VALUES (3, '用户修改密码', '2021-04-27 22:55:39', 'sadmin6', 'sadmin6', NULL);
INSERT INTO `ems_log` VALUES (4, '修改设备信息', '2021-04-27 23:19:00', 'sadmin6', '添加设备', NULL);
INSERT INTO `ems_log` VALUES (5, '修改用户信息', '2021-04-27 23:32:46', 'sadmin6', 'usertime', NULL);
INSERT INTO `ems_log` VALUES (6, '修改设备信息', '2021-04-27 23:34:14', 'sadmin6', '服务器', NULL);
INSERT INTO `ems_log` VALUES (7, '修改设备信息', '2021-04-27 23:34:59', 'sadmin6', '电池', NULL);
INSERT INTO `ems_log` VALUES (8, '修改设备信息', '2021-04-27 23:35:23', 'sadmin6', '烧杯', NULL);
INSERT INTO `ems_log` VALUES (9, '修改设备信息', '2021-04-28 21:33:20', 'sadmin6', 'nameffe97', NULL);
INSERT INTO `ems_log` VALUES (10, '修改用户信息', '2021-04-28 21:34:48', 'admin6', '30baae98', NULL);
INSERT INTO `ems_log` VALUES (11, '添加用户信息', '2021-04-28 21:46:41', 'admin6', 'testAddUserLog', NULL);
INSERT INTO `ems_log` VALUES (12, '添加用户信息', '2021-04-28 21:55:53', 'sadmin6', 'testAddUser', NULL);
INSERT INTO `ems_log` VALUES (13, '添加设备信息', '2021-04-28 22:04:35', 'sadmin6', '添天', NULL);
INSERT INTO `ems_log` VALUES (14, '删除用户信息', '2021-04-28 22:55:42', 'sadmin6', 'addjump04', NULL);
INSERT INTO `ems_log` VALUES (15, '删除设备信息', '2021-04-28 22:59:38', 'sadmin6', 'qwe', NULL);
INSERT INTO `ems_log` VALUES (16, '修改用户信息', '2021-05-01 10:24:13', 'sadmin6', 'djosimon', NULL);
INSERT INTO `ems_log` VALUES (17, '修改设备信息', '2021-05-01 10:24:29', 'sadmin6', '显微镜', NULL);
INSERT INTO `ems_log` VALUES (18, '添加设备信息', '2021-05-04 12:16:29', 'sadmin6', '耗材', NULL);
INSERT INTO `ems_log` VALUES (19, '添加设备信息', '2021-05-04 14:29:15', 'djosimon', '添加BarEqu', NULL);
INSERT INTO `ems_log` VALUES (20, '用户修改密码', '2021-05-04 18:39:29', 'sadmin6', 'sadmin6', NULL);
INSERT INTO `ems_log` VALUES (21, '用户修改密码', '2021-05-04 18:39:41', 'sadmin6', 'sadmin6', NULL);
INSERT INTO `ems_log` VALUES (22, '用户修改密码', '2021-05-04 19:47:58', 'testRegister4', 'testRegister4', NULL);
INSERT INTO `ems_log` VALUES (23, '用户修改密码', '2021-05-04 19:49:22', 'testRegister4', 'testRegister4', NULL);
INSERT INTO `ems_log` VALUES (24, '用户修改密码', '2021-05-04 19:59:20', 'visitor6', 'visitor6', NULL);
INSERT INTO `ems_log` VALUES (25, '用户修改密码', '2021-05-04 20:00:30', 'jerry666', 'jerry666', NULL);
INSERT INTO `ems_log` VALUES (26, '用户修改密码', '2021-05-04 20:00:51', 'jerry666', 'jerry666', NULL);
INSERT INTO `ems_log` VALUES (27, '用户修改密码', '2021-05-04 20:01:08', 'jerry666', 'jerry666', NULL);
INSERT INTO `ems_log` VALUES (28, '用户修改密码', '2021-05-04 20:23:05', 'superadmin', 'superadmin', NULL);
INSERT INTO `ems_log` VALUES (29, '用户修改密码', '2021-05-04 20:23:28', 'superadmin', 'superadmin', NULL);
INSERT INTO `ems_log` VALUES (30, '用户修改密码', '2021-05-04 20:25:49', 'superadmin', 'superadmin', NULL);
INSERT INTO `ems_log` VALUES (31, '用户修改密码', '2021-05-04 20:26:08', 'superadmin', 'superadmin', NULL);
INSERT INTO `ems_log` VALUES (32, '用户修改密码', '2021-05-04 21:47:59', 'visitor6', 'visitor6', NULL);
INSERT INTO `ems_log` VALUES (33, '用户修改密码', '2021-05-04 22:07:23', 'superadmin', 'superadmin', NULL);
INSERT INTO `ems_log` VALUES (34, '用户修改密码', '2021-05-04 22:07:54', 'superadmin', 'superadmin', NULL);
INSERT INTO `ems_log` VALUES (35, '用户修改密码', '2021-05-04 22:20:31', 'sadmin6', 'sadmin6', NULL);
INSERT INTO `ems_log` VALUES (36, '修改用户信息', '2021-05-04 22:59:04', 'sadmin6', 'testRealName', NULL);
INSERT INTO `ems_log` VALUES (37, '用户修改个人密码', '2021-05-05 09:56:39', 'sadmin6', 'sadmin6', NULL);
INSERT INTO `ems_log` VALUES (38, '用户进行了登录操作', '2021-05-05 11:22:58', '654321aaas', '654321aaas', NULL);
INSERT INTO `ems_log` VALUES (39, '用户进行了登录操作', '2021-05-05 11:23:09', 'djosimon', 'djosimon', NULL);
INSERT INTO `ems_log` VALUES (40, '用户进行了登录操作', '2021-05-05 11:27:26', 'djosimon', 'djosimon', NULL);
INSERT INTO `ems_log` VALUES (41, '用户进行了登录操作', '2021-05-05 11:29:03', 'djosimon', 'djosimon', NULL);
INSERT INTO `ems_log` VALUES (42, '用户修改个人密码', '2021-05-05 11:29:45', 'djosimon', 'djosimon', NULL);
INSERT INTO `ems_log` VALUES (43, '用户进行了登录操作', '2021-05-05 11:29:56', 'djosimon', 'djosimon', NULL);
INSERT INTO `ems_log` VALUES (44, '修改了设备的信息', '2021-05-05 11:30:16', 'djosimon', '显微镜', NULL);
INSERT INTO `ems_log` VALUES (45, '用户进行了登录操作', '2021-05-05 11:31:01', 'jerry666', 'jerry666', NULL);
INSERT INTO `ems_log` VALUES (46, '用户进行了登录操作', '2021-05-05 11:34:56', 'tom666', 'tom666', NULL);
INSERT INTO `ems_log` VALUES (47, '用户进行了登录操作', '2021-05-05 11:35:08', 'djosimon', 'djosimon', NULL);
INSERT INTO `ems_log` VALUES (48, '用户进行了登录操作', '2021-05-05 11:35:13', 'djosimon', 'djosimon', NULL);
INSERT INTO `ems_log` VALUES (49, '用户进行了登录操作', '2021-05-05 11:35:30', '2131123asd', '2131123asd', NULL);
INSERT INTO `ems_log` VALUES (50, '用户进行了登录操作', '2021-05-05 11:43:07', '123132asd', '123132asd', NULL);
INSERT INTO `ems_log` VALUES (51, '用户进行了登录操作', '2021-05-05 11:43:55', '123erfdsv', '123erfdsv', NULL);
INSERT INTO `ems_log` VALUES (52, '用户进行了登录操作', '2021-05-05 11:44:25', 'djosimon', 'djosimon', NULL);
INSERT INTO `ems_log` VALUES (53, '用户进行了登录操作', '2021-05-05 11:44:35', 'djosimon', 'djosimon', NULL);
INSERT INTO `ems_log` VALUES (54, '用户进行了登录操作', '2021-05-05 11:45:35', '123adas', '123adas', NULL);
INSERT INTO `ems_log` VALUES (55, '用户进行了登录操作', '2021-05-05 11:45:45', '123adas', '123adas', NULL);
INSERT INTO `ems_log` VALUES (56, '用户进行了登录操作', '2021-05-05 11:46:13', 'asdad23424', 'asdad23424', NULL);
INSERT INTO `ems_log` VALUES (57, '用户进行了登录操作', '2021-05-05 11:46:49', '12313qsda', '12313qsda', NULL);
INSERT INTO `ems_log` VALUES (58, '用户进行了登录操作', '2021-05-05 11:47:12', '12313qsda', '12313qsda', NULL);
INSERT INTO `ems_log` VALUES (59, '用户进行了登录操作', '2021-05-05 11:47:53', 'djosimon', 'djosimon', NULL);
INSERT INTO `ems_log` VALUES (60, '用户进行了登录操作', '2021-05-05 11:47:58', 'djosimon', 'djosimon', NULL);
INSERT INTO `ems_log` VALUES (61, '用户进行了登录操作', '2021-05-05 11:48:43', '123wewa', '123wewa', NULL);
INSERT INTO `ems_log` VALUES (62, '用户进行了登录操作', '2021-05-05 11:48:55', '1231dasd', '1231dasd', NULL);
INSERT INTO `ems_log` VALUES (63, '用户进行了登录操作', '2021-05-05 11:48:55', '1231dasd', '1231dasd', NULL);
INSERT INTO `ems_log` VALUES (64, '用户进行了登录操作', '2021-05-05 11:49:36', '765432asda', '765432asda', NULL);
INSERT INTO `ems_log` VALUES (65, '用户进行了登录操作', '2021-05-05 11:50:53', '8765asdsad', '8765asdsad', NULL);
INSERT INTO `ems_log` VALUES (66, '用户进行了登录操作', '2021-05-05 11:52:09', '876asda', '876asda', NULL);
INSERT INTO `ems_log` VALUES (67, '用户进行了登录操作', '2021-05-05 11:52:17', 'djosimon', 'djosimon', NULL);
INSERT INTO `ems_log` VALUES (68, '用户进行了登录操作', '2021-05-05 11:52:25', 'djosimon', 'djosimon', NULL);
INSERT INTO `ems_log` VALUES (69, '用户进行了登录操作', '2021-05-05 11:52:39', 'sadmin', 'sadmin', NULL);
INSERT INTO `ems_log` VALUES (70, '用户进行了登录操作', '2021-05-05 11:52:42', 'sadmin6', 'sadmin6', NULL);
INSERT INTO `ems_log` VALUES (71, '用户进行了登录操作', '2021-05-05 11:52:54', 'admin6', 'admin6', NULL);
INSERT INTO `ems_log` VALUES (72, '用户进行了登录操作', '2021-05-05 11:57:48', 'jerry666', 'jerry666', NULL);
INSERT INTO `ems_log` VALUES (73, '用户进行了登录操作', '2021-05-05 12:02:47', 'sadmin6', 'sadmin6', NULL);
INSERT INTO `ems_log` VALUES (74, '用户进行了登录操作', '2021-05-05 12:20:30', '30baae98', '30baae98', 2);
INSERT INTO `ems_log` VALUES (75, '用户进行了登录操作', '2021-05-05 12:20:57', 'tom666', 'tom666', 5);
INSERT INTO `ems_log` VALUES (76, '用户进行了登录操作', '2021-05-05 12:22:22', 'visitor6', 'visitor6', 3);
INSERT INTO `ems_log` VALUES (77, '用户进行了登录操作', '2021-05-05 12:23:17', 'admin6', 'admin6', 3);
INSERT INTO `ems_log` VALUES (78, '用户进行了登录操作', '2021-05-05 12:43:11', 'sadmin6', 'sadmin6', 3);
INSERT INTO `ems_log` VALUES (79, '用户进行了登录操作', '2021-05-05 12:43:25', 'admin6', 'admin6', 3);
INSERT INTO `ems_log` VALUES (80, '用户进行了登录操作', '2021-05-05 12:44:04', 'djosimon', 'djosimon', 1);
INSERT INTO `ems_log` VALUES (81, '用户进行了登录操作', '2021-05-05 12:44:11', 'djosimon', 'djosimon', 1);
INSERT INTO `ems_log` VALUES (82, '用户进行了登录操作', '2021-05-05 12:44:36', 'visitor6', 'visitor6', 3);
INSERT INTO `ems_log` VALUES (83, '用户进行了登录操作', '2021-05-05 12:45:19', 'sadmin6', 'sadmin6', 3);
INSERT INTO `ems_log` VALUES (84, '用户进行了登录操作', '2021-05-05 12:45:31', 'visitor6', 'visitor6', 3);
INSERT INTO `ems_log` VALUES (85, '用户进行了登录操作', '2021-05-05 12:48:04', 'admin6', 'admin6', 3);
INSERT INTO `ems_log` VALUES (86, '用户进行了登录操作', '2021-05-05 14:01:32', 'ebcd5c68', 'ebcd5c68', 4);
INSERT INTO `ems_log` VALUES (87, '用户进行了登录操作', '2021-05-05 14:24:58', 'admin6', 'admin6', 3);
INSERT INTO `ems_log` VALUES (88, '用户进行了登录操作', '2021-05-05 14:26:40', 'tom666', 'tom666', 5);
INSERT INTO `ems_log` VALUES (89, '用户进行了登录操作', '2021-05-05 14:26:50', 'jerry666', 'jerry666', 5);
INSERT INTO `ems_log` VALUES (90, '用户进行了登录操作', '2021-05-05 14:27:47', 'tom666', 'tom666', 5);
INSERT INTO `ems_log` VALUES (91, '入库了新的设备', '2021-05-05 14:30:42', 'sadmin6', '脚手架', 3);
INSERT INTO `ems_log` VALUES (92, '用户进行了登录操作', '2021-05-06 13:29:20', 'jerry666', 'jerry666', 5);
INSERT INTO `ems_log` VALUES (93, '用户进行了登录操作', '2021-05-06 13:30:45', 'testRealName', 'testRealName', 0);
INSERT INTO `ems_log` VALUES (94, '用户进行了登录操作', '2021-05-06 13:31:31', 'testRealName', 'testRealName', 1);
INSERT INTO `ems_log` VALUES (95, '用户进行了登录操作', '2021-05-06 13:38:23', 'testRealName', 'testRealName', 1);
INSERT INTO `ems_log` VALUES (96, '用户进行了登录操作', '2021-05-06 13:40:22', 'testRealName', 'testRealName', 1);
INSERT INTO `ems_log` VALUES (97, '用户进行了登录操作', '2021-05-06 13:59:14', 'regOnePlainUser', 'regOnePlainUser', NULL);
INSERT INTO `ems_log` VALUES (98, '用户进行了登录操作', '2021-05-06 20:39:15', 'regOnePlainUser', 'regOnePlainUser', NULL);
INSERT INTO `ems_log` VALUES (99, '用户进行了登录操作', '2021-05-06 20:39:28', 'djosimon', 'djosimon', 1);
INSERT INTO `ems_log` VALUES (100, '用户进行了登录操作', '2021-05-06 20:39:33', 'djosimon', 'djosimon', 1);
INSERT INTO `ems_log` VALUES (101, '用户进行了登录操作', '2021-05-06 20:41:09', 'sadmin6', 'sadmin6', 3);
INSERT INTO `ems_log` VALUES (102, '修改了一个用户的信息', '2021-05-06 21:01:39', 'sadmin6', 'regOnePlainUser', 3);
INSERT INTO `ems_log` VALUES (103, '修改了一个用户的信息', '2021-05-06 21:02:49', 'sadmin6', 'onePlainUser', 3);
INSERT INTO `ems_log` VALUES (104, '用户进行了登录操作', '2021-05-06 21:03:39', 'onePlainUser', 'onePlainUser', 0);
INSERT INTO `ems_log` VALUES (105, '用户进行了登录操作', '2021-05-06 21:08:04', 'helloWorld', 'helloWorld', NULL);
INSERT INTO `ems_log` VALUES (106, '用户进行了登录操作', '2021-05-06 21:08:25', 'sadmin6', 'sadmin6', 3);
INSERT INTO `ems_log` VALUES (107, '修改了设备的信息', '2021-05-06 21:09:02', 'sadmin6', 'name69c186', 3);
INSERT INTO `ems_log` VALUES (108, '修改了设备的信息', '2021-05-06 21:09:51', 'sadmin6', '显微镜', 3);
INSERT INTO `ems_log` VALUES (109, '添加了一个新用户', '2021-05-06 21:12:23', 'sadmin6', 'oneAdmin', 3);
INSERT INTO `ems_log` VALUES (110, '用户进行了登录操作', '2021-05-06 21:19:51', 'jerry666', 'jerry666', 5);
INSERT INTO `ems_log` VALUES (111, '用户进行了登录操作', '2021-05-06 21:26:00', 'sadmin6', 'sadmin6', 3);
INSERT INTO `ems_log` VALUES (112, '用户进行了登录操作', '2021-05-06 21:43:02', 'helloWorld', 'helloWorld', 0);
INSERT INTO `ems_log` VALUES (113, '修改了设备的信息', '2021-05-06 21:52:26', 'sadmin6', '脚手架', 3);
INSERT INTO `ems_log` VALUES (114, '用户进行了登录操作', '2021-05-06 21:54:24', 'oneAdmin', 'oneAdmin', 5);
INSERT INTO `ems_log` VALUES (115, '用户进行了登录操作', '2021-05-06 21:54:41', 'sadmin6', 'sadmin6', 3);
INSERT INTO `ems_log` VALUES (116, '修改了设备的信息', '2021-05-06 21:55:08', 'sadmin6', '脚手架', 3);
INSERT INTO `ems_log` VALUES (117, '用户进行了登录操作', '2021-05-06 21:55:59', 'oneAdmin', 'oneAdmin', 5);
INSERT INTO `ems_log` VALUES (118, '用户进行了登录操作', '2021-05-06 21:56:13', 'tom666', 'tom666', 5);
INSERT INTO `ems_log` VALUES (119, '用户进行了登录操作', '2021-05-06 21:58:03', '123qfa', '123qfa', NULL);
INSERT INTO `ems_log` VALUES (120, '用户进行了登录操作', '2021-05-06 21:58:36', 'admin6', 'admin6', 3);
INSERT INTO `ems_log` VALUES (121, '用户进行了登录操作', '2021-05-06 21:58:50', 'sadmin6', 'sadmin6', 3);
INSERT INTO `ems_log` VALUES (122, '用户进行了登录操作', '2021-05-06 21:59:07', 'admin6', 'admin6', 3);
INSERT INTO `ems_log` VALUES (123, '用户进行了登录操作', '2021-05-06 22:01:42', '方方方', '方方方', NULL);
INSERT INTO `ems_log` VALUES (124, '用户进行了登录操作', '2021-05-06 22:01:52', '方方方', '方方方', NULL);
INSERT INTO `ems_log` VALUES (125, '用户进行了登录操作', '2021-05-06 22:03:01', '方方方', '方方方', NULL);
INSERT INTO `ems_log` VALUES (126, '用户进行了登录操作', '2021-05-06 22:03:23', 'fff', 'fff', NULL);
INSERT INTO `ems_log` VALUES (127, '用户进行了登录操作', '2021-05-06 22:10:41', 'djosimon', 'djosimon', 1);
INSERT INTO `ems_log` VALUES (128, '用户进行了登录操作', '2021-05-06 22:19:16', 'djosimon', 'djosimon', 1);
INSERT INTO `ems_log` VALUES (129, '入库了新的设备', '2021-05-06 22:24:17', 'djosimon', 'wertyuhgfd', 1);
INSERT INTO `ems_log` VALUES (130, '修改了一个用户的信息', '2021-05-06 22:27:29', 'djosimon', 'fff', 1);
INSERT INTO `ems_log` VALUES (131, '修改了一个用户的信息', '2021-05-06 22:29:04', 'djosimon', '芳芳芳', 1);
INSERT INTO `ems_log` VALUES (132, '用户进行了登录操作', '2021-05-06 22:29:43', '芳芳芳', '芳芳芳', 0);
INSERT INTO `ems_log` VALUES (133, '修改了一个用户的信息', '2021-05-06 22:29:54', 'djosimon', 'aaa', 1);
INSERT INTO `ems_log` VALUES (134, '用户进行了登录操作', '2021-05-06 22:30:00', 'aaa', 'aaa', 0);
INSERT INTO `ems_log` VALUES (135, '用户修改个人密码', '2021-05-06 22:30:26', 'aaa', 'aaa', 0);
INSERT INTO `ems_log` VALUES (136, '用户进行了登录操作', '2021-05-06 22:30:33', 'aaa', 'aaa', 0);
INSERT INTO `ems_log` VALUES (137, '用户进行了登录操作', '2021-05-06 22:31:57', 'sadmin6', 'sadmin6', 3);
INSERT INTO `ems_log` VALUES (138, '用户进行了登录操作', '2021-05-06 22:55:30', 'visitor6', 'visitor6', NULL);
INSERT INTO `ems_log` VALUES (139, '用户进行了登录操作', '2021-05-06 23:01:57', '方方方', '方方方', NULL);
INSERT INTO `ems_log` VALUES (140, '用户进行了登录操作', '2021-05-06 23:02:10', '方方方', '方方方', NULL);
INSERT INTO `ems_log` VALUES (141, '用户进行了登录操作', '2021-05-06 23:05:52', '方方方', '方方方', NULL);
INSERT INTO `ems_log` VALUES (142, '用户进行了登录操作', '2021-05-06 23:07:04', '方方方', '方方方', NULL);
INSERT INTO `ems_log` VALUES (143, '用户进行了登录操作', '2021-05-06 23:10:03', '方方方', '方方方', NULL);
INSERT INTO `ems_log` VALUES (144, '用户进行了登录操作', '2021-05-06 23:18:28', '方方方', '方方方', NULL);
INSERT INTO `ems_log` VALUES (145, '用户进行了登录操作', '2021-05-06 23:20:44', '小明', '小明', NULL);
INSERT INTO `ems_log` VALUES (146, '用户进行了登录操作', '2021-05-06 23:30:20', 'djosimon', 'djosimon', 1);
INSERT INTO `ems_log` VALUES (147, '用户进行了登录操作', '2021-05-06 23:30:27', 'djosimon', 'djosimon', 1);
INSERT INTO `ems_log` VALUES (148, '用户进行了登录操作', '2021-05-06 23:46:36', 'jerry666', 'jerry666', NULL);
INSERT INTO `ems_log` VALUES (149, '用户进行了登录操作', '2021-05-07 00:02:34', 'djosimon', 'djosimon', 1);
INSERT INTO `ems_log` VALUES (150, '用户进行了登录操作', '2021-05-07 00:02:38', 'djosimon', 'djosimon', 1);
INSERT INTO `ems_log` VALUES (151, '用户进行了登录操作', '2021-05-07 00:20:38', 'djosimon', 'djosimon', 1);
INSERT INTO `ems_log` VALUES (152, '用户进行了登录操作', '2021-05-08 13:59:58', 'djosimon', 'djosimon', 1);
INSERT INTO `ems_log` VALUES (153, '用户进行了登录操作', '2021-05-08 14:00:46', 'sadmin6', 'sadmin6', 3);
INSERT INTO `ems_log` VALUES (154, '用户进行了登录操作', '2021-05-08 14:02:30', 'sadmin6', 'sadmin6', 3);
INSERT INTO `ems_log` VALUES (155, '用户进行了登录操作', '2021-05-08 14:09:45', 'djosimon', 'djosimon', 1);
INSERT INTO `ems_log` VALUES (156, '用户进行了登录操作', '2021-05-08 14:10:14', 'djosimon', 'djosimon', 1);
INSERT INTO `ems_log` VALUES (157, '用户进行了登录操作', '2021-05-08 14:10:34', 'visitor6', 'visitor6', NULL);
INSERT INTO `ems_log` VALUES (158, '用户进行了登录操作', '2021-05-08 14:15:21', 'sadmin6', 'sadmin6', 3);
INSERT INTO `ems_log` VALUES (159, '用户进行了登录操作', '2021-05-08 14:23:24', 'djosimon', 'djosimon', 1);
INSERT INTO `ems_log` VALUES (160, '用户进行了登录操作', '2021-05-08 14:23:43', 'jerry666', 'jerry666', NULL);
INSERT INTO `ems_log` VALUES (161, '用户进行了登录操作', '2021-05-08 15:55:20', 'sadmin6', 'sadmin6', 3);
INSERT INTO `ems_log` VALUES (162, '用户进行了登录操作', '2021-05-08 15:55:30', 'visitor6', 'visitor6', NULL);
INSERT INTO `ems_log` VALUES (163, '用户进行了登录操作', '2021-05-08 16:35:39', 'sadmin6', 'sadmin6', 3);
INSERT INTO `ems_log` VALUES (164, '用户进行了登录操作', '2021-05-08 16:36:37', 'jerry666', 'jerry666', NULL);
INSERT INTO `ems_log` VALUES (165, '修改了设备的信息', '2021-05-08 16:40:51', 'sadmin6', 'name69d2', 3);
INSERT INTO `ems_log` VALUES (166, '修改了设备的信息', '2021-05-08 16:43:18', 'sadmin6', 'name69d2', 3);
INSERT INTO `ems_log` VALUES (167, '用户进行了登录操作', '2021-05-08 17:17:44', 'admin6', 'admin6', 3);
INSERT INTO `ems_log` VALUES (168, '用户进行了登录操作', '2021-05-08 17:18:06', 'sadmin6', 'sadmin6', 3);
INSERT INTO `ems_log` VALUES (169, '用户进行了登录操作', '2021-05-08 17:18:26', 'admin6', 'admin6', 3);
INSERT INTO `ems_log` VALUES (170, '用户进行了登录操作', '2021-05-08 17:22:46', 'sadmin6', 'sadmin6', 3);
INSERT INTO `ems_log` VALUES (171, '用户进行了登录操作', '2021-05-08 17:33:44', 'sadmin6', 'sadmin6', 3);
INSERT INTO `ems_log` VALUES (172, '用户进行了登录操作', '2021-05-08 17:41:03', 'djosimon', 'djosimon', 1);
INSERT INTO `ems_log` VALUES (173, '用户进行了登录操作', '2021-05-08 18:17:28', 'sadmin6', 'sadmin6', 3);
INSERT INTO `ems_log` VALUES (174, '用户进行了登录操作', '2021-05-08 18:25:24', 'ecd90135', 'ecd90135', NULL);
INSERT INTO `ems_log` VALUES (175, '用户进行了登录操作', '2021-05-08 21:18:43', 'visitor6', 'visitor6', NULL);
INSERT INTO `ems_log` VALUES (176, '用户进行了登录操作', '2021-05-08 21:19:38', 'zhangsan', 'zhangsan', NULL);
INSERT INTO `ems_log` VALUES (177, '用户进行了登录操作', '2021-05-08 21:21:15', 'helloWorld', 'helloWorld', NULL);
INSERT INTO `ems_log` VALUES (178, '用户进行了登录操作', '2021-05-08 21:23:33', 'sadmin6', 'sadmin6', 3);
INSERT INTO `ems_log` VALUES (179, '用户进行了登录操作', '2021-05-08 21:24:48', 'helloWorld', 'helloWorld', NULL);
INSERT INTO `ems_log` VALUES (180, '用户进行了登录操作', '2021-05-08 21:27:25', 'zhangsan', 'zhangsan', NULL);
INSERT INTO `ems_log` VALUES (181, '用户进行了登录操作', '2021-05-08 21:31:02', 'helloWorld', 'helloWorld', NULL);
INSERT INTO `ems_log` VALUES (182, '用户进行了登录操作', '2021-05-08 23:22:42', 'djosimon', 'djosimon', 1);
INSERT INTO `ems_log` VALUES (183, '用户进行了登录操作', '2021-05-08 23:24:09', 'admin6', 'admin6', 3);
INSERT INTO `ems_log` VALUES (184, '用户进行了登录操作', '2021-05-08 23:25:45', 'tom666', 'tom666', 5);
INSERT INTO `ems_log` VALUES (185, '用户进行了登录操作', '2021-05-08 23:26:52', 'djosimon', 'djosimon', 1);
INSERT INTO `ems_log` VALUES (186, '用户进行了登录操作', '2021-05-08 23:27:23', 'visitor6', 'visitor6', NULL);
INSERT INTO `ems_log` VALUES (187, '用户进行了登录操作', '2021-05-08 23:35:18', 'admin6', 'admin6', 3);
INSERT INTO `ems_log` VALUES (188, '用户进行了登录操作', '2021-05-08 23:40:16', 'sadmin6', 'sadmin6', 3);
INSERT INTO `ems_log` VALUES (189, '用户进行了登录操作', '2021-05-08 23:51:21', 'visitor6', 'visitor6', NULL);
INSERT INTO `ems_log` VALUES (190, '用户进行了登录操作', '2021-05-08 23:54:47', 'djosimon', 'djosimon', 1);
INSERT INTO `ems_log` VALUES (191, '用户进行了登录操作', '2021-05-09 00:05:59', 'jerry666', 'jerry666', NULL);
INSERT INTO `ems_log` VALUES (192, '用户进行了登录操作', '2021-05-09 00:08:02', 'sadmin6', 'sadmin6', 3);
INSERT INTO `ems_log` VALUES (193, '用户进行了登录操作', '2021-05-09 00:08:31', 'zhangsan', 'zhangsan', NULL);
INSERT INTO `ems_log` VALUES (194, '用户进行了登录操作', '2021-05-09 00:22:18', 'djosimon', 'djosimon', 1);
INSERT INTO `ems_log` VALUES (195, '用户进行了登录操作', '2021-05-09 00:43:46', 'djosimon', 'djosimon', 1);
INSERT INTO `ems_log` VALUES (196, '用户进行了登录操作', '2021-05-09 00:44:31', 'djosimon', 'djosimon', 1);
INSERT INTO `ems_log` VALUES (197, '用户进行了登录操作', '2021-05-09 00:47:52', 'admin6', 'admin6', 3);
INSERT INTO `ems_log` VALUES (198, '用户进行了登录操作', '2021-05-09 00:49:34', 'sadmin6', 'sadmin6', 3);
INSERT INTO `ems_log` VALUES (199, '用户进行了登录操作', '2021-05-09 08:02:22', 'visitor6', 'visitor6', NULL);
INSERT INTO `ems_log` VALUES (200, '用户进行了登录操作', '2021-05-09 08:02:30', 'admin6', 'admin6', 3);
INSERT INTO `ems_log` VALUES (201, '用户进行了登录操作', '2021-05-09 08:02:50', 'sadmin6', 'sadmin6', 3);
INSERT INTO `ems_log` VALUES (202, '用户进行了登录操作', '2021-05-09 08:24:29', 'xiaoli', 'xiaoli', 4);

-- ----------------------------
-- Table structure for ems_menu
-- ----------------------------
DROP TABLE IF EXISTS `ems_menu`;
CREATE TABLE `ems_menu`  (
  `id` int(0) NOT NULL AUTO_INCREMENT,
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `path` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `component` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `iconCls` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `keepAlive` tinyint(0) DEFAULT NULL,
  `requireAuth` tinyint(0) DEFAULT NULL,
  `parentId` int(0) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of ems_menu
-- ----------------------------
INSERT INTO `ems_menu` VALUES (1, NULL, NULL, NULL, '所有', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `ems_menu` VALUES (2, NULL, '/table', 'Table', '表信息', NULL, NULL, NULL, 1, 1);
INSERT INTO `ems_menu` VALUES (3, NULL, '/table/member-table', 'MemberTable', '用户信息', NULL, NULL, NULL, 1, 2);
INSERT INTO `ems_menu` VALUES (4, NULL, '/table/equ-table', 'EquTable', '设备信息', NULL, NULL, NULL, 1, 2);
INSERT INTO `ems_menu` VALUES (5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for ems_per_meta
-- ----------------------------
DROP TABLE IF EXISTS `ems_per_meta`;
CREATE TABLE `ems_per_meta`  (
  `id` int(0) NOT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `roles` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of ems_per_meta
-- ----------------------------
INSERT INTO `ems_per_meta` VALUES (1, '权限', 'lock', NULL);
INSERT INTO `ems_per_meta` VALUES (2, '页面权限', NULL, NULL);
INSERT INTO `ems_per_meta` VALUES (3, '指令权限', NULL, NULL);
INSERT INTO `ems_per_meta` VALUES (4, '角色权限', NULL, NULL);

-- ----------------------------
-- Table structure for ems_permission
-- ----------------------------
DROP TABLE IF EXISTS `ems_permission`;
CREATE TABLE `ems_permission`  (
  `id` int(0) NOT NULL AUTO_INCREMENT,
  `per_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '权限英文名称',
  `per_name_zh` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '权限中文名称',
  `per_desc` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '权限描述',
  `per_method` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '请求资源的方法（GET/POST/PUT/DELETE）',
  `per_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '资源路径',
  `p_Id` int(0) DEFAULT NULL COMMENT 'pId',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `path` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `component` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `redirect` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `always_show` bit(1) DEFAULT NULL COMMENT '是否始终显示根菜单',
  `meta` int(0) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 36 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of ems_permission
-- ----------------------------
INSERT INTO `ems_permission` VALUES (5, 'per_get_user', NULL, NULL, 'GET', '/user*/**', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `ems_permission` VALUES (6, 'per_post_user', NULL, NULL, 'POST', '/user*/**', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `ems_permission` VALUES (7, 'per_user_put', NULL, NULL, 'PUT', '/user*/**', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `ems_permission` VALUES (8, 'per_user_all', NULL, NULL, 'ALL', '/user*/**', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `ems_permission` VALUES (10, 'per_user_login', NULL, NULL, 'POST', '/login', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `ems_permission` VALUES (11, 'per_user_info', NULL, '获取当前登录用户的信息', 'GET', '/getUserVOInfo', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `ems_permission` VALUES (14, 'per_per_get', NULL, '获取权限的信息', 'GET', '/per/**', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `ems_permission` VALUES (15, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '/permission', 'layout/Layout', '/permission/index', b'1', 1);
INSERT INTO `ems_permission` VALUES (16, NULL, NULL, NULL, NULL, NULL, 15, 'PagePermission', '/page', 'views/permission/page', NULL, NULL, 2);
INSERT INTO `ems_permission` VALUES (17, NULL, NULL, NULL, NULL, NULL, 15, 'DirectivePermission', '/directive', 'views/permission/directive', NULL, NULL, 3);
INSERT INTO `ems_permission` VALUES (18, NULL, NULL, NULL, NULL, NULL, 15, 'RolePermission', '/role', 'views/permission/role', NULL, NULL, 4);
INSERT INTO `ems_permission` VALUES (19, 'per_get_room', NULL, NULL, 'GET', '/room/**', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `ems_permission` VALUES (20, 'per_post_room', NULL, NULL, 'POST', '/room/**', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `ems_permission` VALUES (21, 'per_put_room', NULL, NULL, 'PUT', '/room/**', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `ems_permission` VALUES (22, 'per_room_all', NULL, NULL, 'ALL', '/room/**', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `ems_permission` VALUES (23, 'per_get_role', NULL, NULL, 'GET', '/role/**', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `ems_permission` VALUES (24, 'per_post_role', NULL, NULL, 'POST', '/role/**', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `ems_permission` VALUES (25, 'per_put_role', NULL, NULL, 'PUT', '/role/**', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `ems_permission` VALUES (26, 'per_role_all', NULL, NULL, 'ALL', '/role/**', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `ems_permission` VALUES (27, 'per_get_equ', NULL, NULL, 'GET', '/equ*/**', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `ems_permission` VALUES (28, 'per_post_equ', NULL, NULL, 'POST', '/equ*/**', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `ems_permission` VALUES (29, 'per_put_equ', NULL, NULL, 'PUT', '/equ*/**', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `ems_permission` VALUES (30, 'per_equ_all', NULL, NULL, 'ALL', '/equ*/**', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `ems_permission` VALUES (31, 'per_upload_avatar', NULL, NULL, 'ALL', '/user/upload/avatar', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `ems_permission` VALUES (32, 'per_user_register', NULL, NULL, 'POST', '/register', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `ems_permission` VALUES (33, 'per_user_modifyProfile', NULL, NULL, 'ALL', '/user/modifyProfile', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `ems_permission` VALUES (34, 'per_user_getRoomLog', NULL, NULL, 'GET', '/log/page', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `ems_permission` VALUES (35, 'per_user_getUserLog', NULL, NULL, 'GET', '/log/limit/**', NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for ems_role
-- ----------------------------
DROP TABLE IF EXISTS `ems_role`;
CREATE TABLE `ems_role`  (
  `id` int(0) NOT NULL AUTO_INCREMENT COMMENT '角色id',
  `role_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '角色中文名称',
  `role_name_zh` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '角色英文名称',
  `role_create_time` datetime(0) DEFAULT NULL COMMENT '角色创建时间',
  `role_description` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '角色描述',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of ems_role
-- ----------------------------
INSERT INTO `ems_role` VALUES (1, 'ROLE_VISITOR', '普通游客', '2021-01-12 14:49:05', '普通用户（学生，老师）');
INSERT INTO `ems_role` VALUES (2, 'ROLE_ADMIN', '管理员', '2021-01-12 14:51:57', '一般设备管理员，只能查看本单位管理的设备信息。');
INSERT INTO `ems_role` VALUES (3, 'ROLE_SUPERADMIN', '超级管理员', '2021-01-12 14:52:08', '超级设备管理员（教学设备管理处人员），拥有所有权限，可以查看全校所有设备信息。');
INSERT INTO `ems_role` VALUES (4, 'ROLE_ANONYMOUS', '陌生人', '2021-03-04 13:13:01', '陌生人，校外人员。');

-- ----------------------------
-- Table structure for ems_role_per
-- ----------------------------
DROP TABLE IF EXISTS `ems_role_per`;
CREATE TABLE `ems_role_per`  (
  `id` int(0) NOT NULL AUTO_INCREMENT COMMENT '角色权限表',
  `role_id` int(0) NOT NULL COMMENT '角色id',
  `per_id` int(0) NOT NULL COMMENT '权限id',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 58 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of ems_role_per
-- ----------------------------
INSERT INTO `ems_role_per` VALUES (9, 2, 5);
INSERT INTO `ems_role_per` VALUES (10, 2, 6);
INSERT INTO `ems_role_per` VALUES (11, 2, 7);
INSERT INTO `ems_role_per` VALUES (14, 1, 5);
INSERT INTO `ems_role_per` VALUES (15, 3, 8);
INSERT INTO `ems_role_per` VALUES (16, 1, 10);
INSERT INTO `ems_role_per` VALUES (17, 2, 10);
INSERT INTO `ems_role_per` VALUES (18, 3, 10);
INSERT INTO `ems_role_per` VALUES (19, 1, 11);
INSERT INTO `ems_role_per` VALUES (20, 2, 11);
INSERT INTO `ems_role_per` VALUES (21, 3, 11);
INSERT INTO `ems_role_per` VALUES (28, 3, 14);
INSERT INTO `ems_role_per` VALUES (29, 1, 19);
INSERT INTO `ems_role_per` VALUES (30, 2, 19);
INSERT INTO `ems_role_per` VALUES (31, 2, 20);
INSERT INTO `ems_role_per` VALUES (32, 2, 21);
INSERT INTO `ems_role_per` VALUES (33, 3, 22);
INSERT INTO `ems_role_per` VALUES (34, 1, 23);
INSERT INTO `ems_role_per` VALUES (35, 2, 23);
INSERT INTO `ems_role_per` VALUES (36, 2, 24);
INSERT INTO `ems_role_per` VALUES (37, 2, 25);
INSERT INTO `ems_role_per` VALUES (38, 3, 26);
INSERT INTO `ems_role_per` VALUES (39, 1, 27);
INSERT INTO `ems_role_per` VALUES (40, 2, 27);
INSERT INTO `ems_role_per` VALUES (41, 2, 28);
INSERT INTO `ems_role_per` VALUES (42, 2, 29);
INSERT INTO `ems_role_per` VALUES (43, 3, 30);
INSERT INTO `ems_role_per` VALUES (44, 1, 31);
INSERT INTO `ems_role_per` VALUES (45, 2, 31);
INSERT INTO `ems_role_per` VALUES (46, 3, 31);
INSERT INTO `ems_role_per` VALUES (47, 1, 32);
INSERT INTO `ems_role_per` VALUES (48, 2, 32);
INSERT INTO `ems_role_per` VALUES (49, 3, 32);
INSERT INTO `ems_role_per` VALUES (50, 4, 32);
INSERT INTO `ems_role_per` VALUES (51, 1, 33);
INSERT INTO `ems_role_per` VALUES (52, 2, 33);
INSERT INTO `ems_role_per` VALUES (53, 3, 33);
INSERT INTO `ems_role_per` VALUES (54, 1, 35);
INSERT INTO `ems_role_per` VALUES (55, 2, 35);
INSERT INTO `ems_role_per` VALUES (56, 3, 35);
INSERT INTO `ems_role_per` VALUES (57, 2, 34);
INSERT INTO `ems_role_per` VALUES (58, 3, 34);

-- ----------------------------
-- Table structure for ems_room
-- ----------------------------
DROP TABLE IF EXISTS `ems_room`;
CREATE TABLE `ems_room`  (
  `id` int(0) NOT NULL AUTO_INCREMENT COMMENT '实践室编号',
  `room_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '实践室名称',
  `room_desc` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '实践室描述信息',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of ems_room
-- ----------------------------
INSERT INTO `ems_room` VALUES (1, '实践室A', NULL);
INSERT INTO `ems_room` VALUES (2, '实践室B', NULL);
INSERT INTO `ems_room` VALUES (3, '实践室C', NULL);
INSERT INTO `ems_room` VALUES (4, '实践室D', NULL);
INSERT INTO `ems_room` VALUES (5, '实践室E', NULL);

-- ----------------------------
-- Table structure for ems_strategy
-- ----------------------------
DROP TABLE IF EXISTS `ems_strategy`;
CREATE TABLE `ems_strategy`  (
  `id` int(0) NOT NULL AUTO_INCREMENT,
  `room_id` int(0) DEFAULT NULL,
  `is_nums` bit(1) DEFAULT NULL,
  `is_quantity` bit(1) DEFAULT NULL,
  `is_use_cate` bit(1) DEFAULT NULL,
  `nums_weight` int(0) DEFAULT NULL,
  `quantity_weight` int(0) DEFAULT NULL,
  `ke_yan_weight` int(0) DEFAULT NULL,
  `bi_sai_weight` int(0) DEFAULT NULL,
  `shou_ke_weight` int(0) DEFAULT NULL,
  `ge_ren_weight` int(0) DEFAULT NULL,
  `xiao_wai_weight` int(0) DEFAULT NULL,
  `qi_ta_weight` int(0) DEFAULT NULL,
  `show_ke_yan` bit(1) DEFAULT NULL,
  `show_bi_sai` bit(1) DEFAULT NULL,
  `show_shou_ke` bit(1) DEFAULT NULL,
  `show_ge_ren` bit(1) DEFAULT NULL,
  `show_xiao_wai` bit(1) DEFAULT NULL,
  `show_qi_ta` bit(1) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of ems_strategy
-- ----------------------------
INSERT INTO `ems_strategy` VALUES (12, 3, b'0', b'1', b'0', 5, 2, 10, 8, 5, 3, 2, 1, b'1', b'1', b'1', b'1', b'1', b'1');
INSERT INTO `ems_strategy` VALUES (13, 1, b'1', b'1', b'1', 1, 2, 10, 8, 5, 3, 2, 1, b'1', b'1', b'1', b'1', b'1', b'1');

-- ----------------------------
-- Table structure for ems_user
-- ----------------------------
DROP TABLE IF EXISTS `ems_user`;
CREATE TABLE `ems_user`  (
  `id` int(0) NOT NULL AUTO_INCREMENT COMMENT '用户id',
  `user_room` int(0) DEFAULT NULL COMMENT '用户所负责的教学单位设备库id（fk）',
  `login_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL COMMENT '用户登录名',
  `login_pwd` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL COMMENT '用户登录密码',
  `real_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '用户的真实姓名',
  `user_sex` int(0) DEFAULT NULL COMMENT '用户性别（1-男；2-女；3-保密）',
  `user_phone` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '手机号',
  `user_email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '电子邮箱',
  `create_time` datetime(0) DEFAULT NULL COMMENT '创建时间',
  `login_time` datetime(0) DEFAULT NULL COMMENT '登录时间',
  `last_login_time` datetime(0) DEFAULT NULL COMMENT '上一次登录时间',
  `login_count` int(0) DEFAULT NULL COMMENT '登录次数',
  `user_picture` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '用户的头像',
  `remark` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 289 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of ems_user
-- ----------------------------
INSERT INTO `ems_user` VALUES (1, 1, 'djosimon', '654321a', '邓佳', 1, '18402894534', 'super@admin.com', '2021-01-01 15:54:22', '2021-01-01 15:54:27', '2021-01-01 15:54:35', 10, 'http://img.djosimon.top/684b8318e8104e2d961727316fde40ee.png', '这是一个超级管理员账户');
INSERT INTO `ems_user` VALUES (2, 5, 'tom666', '654321a', '汤姆', 1, '13683764290', 'tom@tom.com', '2021-01-08 12:04:50', '2021-01-08 12:04:52', '2021-01-08 12:04:57', 1, 'http://img.djosimon.top/9a83e9c8f04e44adb11df8cac1b64394.jpg', '超级管理员汤姆CAT');
INSERT INTO `ems_user` VALUES (3, NULL, 'jerry666', '654321a', '杰瑞', 2, '18402894534', 'jerry@jerry.com', '2021-01-08 12:16:52', '2021-01-08 12:16:57', '2021-01-08 12:16:59', 1, 'http://img.djosimon.top/e60ddac53acd4ffd8de6cc02254e406c.jpg', '超级管理员杰瑞');
INSERT INTO `ems_user` VALUES (4, NULL, 'zhangsan', '654321a', '张三', 3, '15639827833', 'zs@123.com', '2021-01-08 04:49:37', '2021-01-08 04:49:37', '2021-01-08 04:49:37', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', '张三6');
INSERT INTO `ems_user` VALUES (5, 4, 'xiaoli', '654321a', '小李', 3, '15635097813', 'ls@ls.com', '2021-01-08 13:00:34', '2021-01-08 13:00:34', '2021-01-08 13:00:34', 1, 'http://img.djosimon.top/857d75f52237440da0f164fa5a45e5be.png', 'undefined_ADMIN');
INSERT INTO `ems_user` VALUES (7, NULL, 'wangwu', '654321', '王小五', 3, '15639839855', 'ww@ww.com', '2021-01-12 10:38:37', '2021-01-12 10:38:37', '2021-01-12 10:38:37', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', 'asdas');
INSERT INTO `ems_user` VALUES (15, NULL, '9af93b6', 'pwd9af', '9AF93B', 2, '60000000006', '9af@9AF.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (16, NULL, '1446f57', 'pwd144', '1446F5', 1, '10000000007', '144@144.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', '我是用户16_VISITOR');
INSERT INTO `ems_user` VALUES (17, NULL, 'c45b3f8', 'pwdc45', 'C45B3F', 1, '40000000008', 'c45@C45.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (18, NULL, 'd241669', 'pwdd24', 'D24166', 3, '20000000009', 'd24@D24.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (19, NULL, '53278f10', 'pwd532', '53278F', 3, '30000000010', '532@532.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (20, NULL, '5c0f4f11', 'pwd5c0', '5C0F4F', 1, '20000000011', '5c0@5C0.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (21, NULL, '6c5b1112', 'pwd6c5', '6C5B11', 1, '80000000012', '6c5@6C5.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (24, NULL, '24fb7615', 'pwd24f', '24FB76', 3, '20000000015', '24f@24F.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (25, NULL, '5ea9fe16', 'pwd5ea', '5EA9FE', 2, '20000000016', '5ea@5EA.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (26, NULL, '23ac0c17', 'pwd23a', '23AC0C', 1, '60000000017', '23a@23A.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (27, NULL, '09bf5c18', 'pwd09b', '09BF5C', 1, '90000000018', '09b@09B.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (28, NULL, 'c11d9019', 'pwdc11', 'C11D90', 3, '40000000019', 'c11@C11.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (29, NULL, '62d97820', 'pwd62d', '62D978', 2, '70000000020', '62d@62D.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (31, NULL, '19609622', 'pwd196', '196096', 2, '50000000022', '196@196.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (32, NULL, '24f35523', 'pwd24f', '24F355', 1, '50000000023', '24f@24F.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (33, NULL, '1130b524', 'pwd113', '1130B5', 1, '80000000024', '113@113.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (34, NULL, '6eaa9925', 'pwd6ea', '6EAA99', 2, '60000000025', '6ea@6EA.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (35, NULL, '61713026', 'pwd617', '617130', 1, '90000000026', '617@617.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (36, NULL, '9b8c5a27', 'pwd9b8', '9B8C5A', 3, '10000000027', '9b8@9B8.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (37, NULL, 'f1364e28', 'pwdf13', 'F1364E', 2, '50000000028', 'f13@F13.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (38, NULL, '97b0cb29', 'pwd97b', '97B0CB', 2, '80000000029', '97b@97B.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (39, NULL, '54b0d730', 'pwd54b', '54B0D7', 1, '60000000030', '54b@54B.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (41, NULL, '05cf2b32', 'pwd05c', '05CF2B', 3, '70000000032', '05c@05C.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (42, NULL, '70038c33', 'pwd700', '70038C', 1, '40000000033', '700@700.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (43, NULL, 'da333134', 'pwdda3', 'DA3331', 2, '40000000034', 'da3@DA3.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (44, NULL, 'ecd90135', 'pwdecd4', 'ECD901', 2, '', 'ecd@ECD.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/60261be913cf46d9947ece50d63c814d.png', '普通用户');
INSERT INTO `ems_user` VALUES (45, NULL, 'cf8d7d36', 'pwdcf8', 'CF8D7D', 3, '40000000036', 'cf8@CF8.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (46, NULL, '5544c937', 'pwd554', '5544C9', 2, '40000000037', '554@554.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (47, NULL, '6c2f5238', 'pwd6c2', '6C2F52', 3, '70000000038', '6c2@6C2.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (48, NULL, '03020d39', 'pwd030', '03020D', 3, '20000000039', '030@030.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (49, NULL, '8bb39e40', 'pwd8bb', '8BB39E', 1, '30000000040', '8bb@8BB.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (50, NULL, '19807341', 'pwd198', '198073', 2, '10000000041', '198@198.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (51, NULL, '51821042', 'pwd518', '518210', 2, '10000000042', '518@518.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (52, NULL, '94a89d43', 'pwd94a', '94A89D', 3, '40000000043', '94a@94A.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (53, NULL, '8e654a44', 'pwd8e6', '8E654A', 1, '40000000044', '8e6@8E6.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (54, NULL, '74ed5a45', 'pwd74e', '74ED5A', 1, '50000000045', '74e@74E.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (55, NULL, 'ee1ffa46', 'pwdee1', 'EE1FFA', 3, '30000000046', 'ee1@EE1.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (56, NULL, '08f2a847', 'pwd08f', '08F2A8', 1, '90000000047', '08f@08F.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (57, NULL, '9d342748', 'pwd9d3', '9D3427', 3, '50000000048', '9d3@9D3.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (58, NULL, '238e6349', 'pwd238', '238E63', 1, '90000000049', '238@238.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (59, NULL, '96f7b550', 'pwd96f', '96F7B5', 2, '40000000050', '96f@96F.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (60, NULL, '3a820851', 'pwd3a8', '3A8208', 2, '20000000051', '3a8@3A8.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (61, NULL, 'ebbd6e52', 'pwdebb', 'EBBD6E', 3, '40000000052', 'ebb@EBB.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (62, NULL, '0f01bf53', 'pwd0f0', '0F01BF', 1, '90000000053', '0f0@0F0.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (63, NULL, '4a858754', 'pwd4a8', '4A8587', 3, '70000000054', '4a8@4A8.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (64, NULL, 'f17ae555', 'pwdf17', 'F17AE5', 3, '60000000055', 'f17@F17.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (65, NULL, '22cf5d56', 'pwd22c', '22CF5D', 2, '20000000056', '22c@22C.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (67, NULL, 'c688f558', 'pwdc68', 'C688F5', 2, '70000000058', 'c68@C68.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (68, NULL, '02587b59', 'pwd025', '02587B', 3, '40000000059', '025@025.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (69, NULL, '666e7360', 'pwd666', '666E72', 2, '30000000060', '666@666.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (70, NULL, '19bd1161', 'pwd19b', '19BD11', 3, '50000000061', '19b@19B.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (71, NULL, '87ddea62', 'pwd87d', '87DDEA', 2, '20000000062', '87d@87D.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (72, NULL, '88752063', 'pwd887', '887520', 2, '20000000063', '887@887.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (74, NULL, 'ea1aef65', 'pwdea1', 'EA1AEF', 1, '60000000065', 'ea1@EA1.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (75, NULL, 'cac81666', 'pwdcac', 'CAC816', 1, '70000000066', 'cac@CAC.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (76, NULL, '57683c67', 'pwd576', '57683C', 3, '60000000067', '576@576.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (77, NULL, 'ebcd5c68', 'pwdebc7', 'EBCD5C', 2, '60000000068', 'ebc@EBC.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (78, NULL, 'f8f6f569', 'pwdf8f', 'F8F6F5', 1, '70000000069', 'f8f@F8F.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (79, NULL, '9d4eed70', 'pwd9d4', '9D4EED', 3, '90000000070', '9d4@9D4.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (80, NULL, '0af19171', 'pwd0af', '0AF191', 3, '30000000071', '0af@0AF.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (81, NULL, '8e61ed72', 'pwd8e6', '8E61ED', 1, '80000000072', '8e6@8E6.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (85, NULL, 'a201f576', 'pwda20', 'A201F5', 2, '60000000076', 'a20@A20.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (86, NULL, '5a250d77', 'pwd5a2', '5A250D', 1, '80000000077', '5a2@5A2.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (87, NULL, '960d8b78', 'pwd960', '960D8B', 3, '80000000078', '960@960.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (88, NULL, '8', 'pwd7fd', '8888', 3, '10000008888', '88@7FD.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', '88用户的备注信息');
INSERT INTO `ems_user` VALUES (89, NULL, '5c6c7580', 'pwd5c6', '5C6C75', 2, '80000000080', '5c6@5C6.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (90, NULL, '137d9d81', 'pwd137', '137D9D', 1, '80000000081', '137@137.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (94, NULL, '49efae85', 'pwd49e', '49EFAE', 1, '90000000085', '49e@49E.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (96, NULL, '4a68c087', 'pwd4a6', '4A68C0', 1, '60000000087', '4a6@4A6.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (97, NULL, '04fc2188', 'pwd04f', '04FC21', 1, '80000000088', '04f@04F.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (98, NULL, '65187689', 'pwd651', '651876', 3, '30000000089', '651@651.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (99, NULL, '0a4c4e90', 'pwd0a4', '0A4C4E', 3, '30000000090', '0a4@0A4.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (100, NULL, 'af2b5d91', 'pwdaf2', 'AF2B5D', 1, '10000000091', 'af2@AF2.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (101, NULL, 'visitor6', '654321a', '王多鱼', 2, '18402894534', 'ad0@AD0.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/2a0b398c2f7d42d3b893c057ca945e6a.png', NULL);
INSERT INTO `ems_user` VALUES (102, 3, 'admin6', '654321a', '管理员', 1, '18402894534', 'ad@11D.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3abd742e0fae42c2bf6114b90d8f1a95.png', '我是admin6');
INSERT INTO `ems_user` VALUES (103, 3, 'sadmin6', '654321a', '超管', 3, '18402894534', 'super@admin.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/1aa31770d42c4fc3b3e4dc5aeb3b45b2.png', '超级管理员账户');
INSERT INTO `ems_user` VALUES (107, NULL, '30baae98', 'pwd30b', '30BAAE', 2, '18402894598', '30b@30B.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', '修改实体信息应该进行记录');
INSERT INTO `ems_user` VALUES (108, NULL, 'b4431b99', 'pwdb44', 'B4431B', 2, '60000000099', 'b44@B44.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (112, NULL, '007ba4103', 'pwd007', '007BA4', 2, '60000000103', '007@007.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (113, NULL, '2419e5104', 'pwd241', '2419E5', 1, '20000000104', '241@241.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (114, NULL, 'fa7c71105', 'pwdfa7', 'FA7C71', 3, '30000000105', 'fa7@FA7.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (116, NULL, '0b3647107', 'pwd0b3', '0B3647', 2, '40000000107', '0b3@0B3.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (117, NULL, '61fb3b108', 'pwd61f', '61FB3B', 2, '70000000108', '61f@61F.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (120, NULL, '8ccd9e111', 'pwd8cc', '8CCD9E', 2, '20000000111', '8cc@8CC.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (122, NULL, '066b05113', 'pwd066', '066B05', 1, '60000000113', '066@066.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (124, NULL, '1ea80c115', 'pwd1ea', '1EA80C', 2, '80000000115', '1ea@1EA.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (125, NULL, '02233d116', 'pwd022', '02233D', 2, '40000000116', '022@022.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (126, NULL, 'fc104b117', 'pwdfc1', 'FC104B', 2, '80000000117', 'fc1@FC1.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (127, NULL, '213da6118', 'pwd213', '213DA6', 3, '60000000118', '213@213.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (128, NULL, 'a3603a119', 'pwda36', 'A3603A', 3, '20000000119', 'a36@A36.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (129, NULL, 'a96064120', 'pwda96', 'A96064', 3, '90000000120', 'a96@A96.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (130, NULL, '3a7144121', 'pwd3a7', '3A7144', 1, '50000000121', '3a7@3A7.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (131, NULL, '889282122', 'pwd889', '889282', 2, '80000000122', '889@889.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (132, NULL, 'b4fede123', 'pwdb4f', 'B4FEDE', 1, '50000000123', 'b4f@B4F.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (133, NULL, 'ad6c79124', 'pwdad6', 'AD6C79', 3, '20000000124', 'ad6@AD6.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (136, NULL, 'cb8c18127', 'pwdcb8', 'CB8C18', 2, '50000000127', 'cb8@CB8.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (137, NULL, '979913128', 'pwd979', '979913', 2, '30000000128', '979@979.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (138, NULL, '88b59f129', 'pwd88b', '88B59F', 1, '30000000129', '88b@88B.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (139, NULL, '5e18aa130', 'pwd5e1', '5E18AA', 2, '80000000130', '5e1@5E1.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (140, NULL, 'e72a7d131', 'pwde72', 'E72A7D', 3, '90000000131', 'e72@E72.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (141, NULL, '15b557132', 'pwd15b', '15B557', 3, '60000000132', '15b@15B.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (142, NULL, 'a39865133', 'pwda39', 'A39865', 2, '50000000133', 'a39@A39.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (143, NULL, 'e51411134', 'pwde51', 'E51411', 2, '60000000134', 'e51@E51.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (144, NULL, '187abb135', 'pwd187', '187ABB', 3, '80000000135', '187@187.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (145, NULL, '159425136', 'pwd159', '159425', 2, '20000000136', '159@159.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (146, NULL, '1f697e137', 'pwd1f6', '1F697E', 2, '40000000137', '1f6@1F6.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (147, NULL, 'adbf33138', 'pwdadb', 'ADBF33', 1, '90000000138', 'adb@ADB.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (148, NULL, '68a250139', 'pwd68a', '68A250', 3, '60000000139', '68a@68A.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (149, NULL, '8b0846140', 'pwd8b0', '8B0846', 3, '90000000140', '8b0@8B0.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (150, NULL, 'a3a4b3141', 'pwda3a', 'A3A4B3', 1, '60000000141', 'a3a@A3A.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (151, NULL, 'b2ce72142', 'pwdb2c', 'B2CE72', 1, '70000000142', 'b2c@B2C.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (152, NULL, '748a9f143', 'pwd748', '748A9F', 1, '90000000143', '748@748.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (153, NULL, '64b156144', 'pwd64b', '64B156', 1, '20000000144', '64b@64B.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (154, NULL, '5d5828145', 'pwd5d5', '5D5828', 2, '70000000145', '5d5@5D5.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (155, NULL, 'aa9bc2146', 'pwdaa9', 'AA9BC2', 3, '20000000146', 'aa9@AA9.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (156, NULL, 'f23a2c147', 'pwdf23', 'F23A2C', 2, '60000000147', 'f23@F23.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (157, NULL, 'bdfbc3148', 'pwdbdf', 'BDFBC3', 3, '50000000148', 'bdf@BDF.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (158, NULL, '386cf7149', 'pwd386', '386CF7', 2, '30000000149', '386@386.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (159, NULL, '9f9716150', 'pwd9f9', '9F9716', 3, '50000000150', '9f9@9F9.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (160, NULL, 'c940b4151', 'pwdc94', 'C940B4', 2, '20000000151', 'c94@C94.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (161, NULL, 'b7baae152', 'pwdb7b', 'B7BAAE', 2, '90000000152', 'b7b@B7B.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (162, NULL, '244484153', 'pwd244', '244484', 3, '10000000153', '244@244.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (163, NULL, 'ffd6b6154', 'pwdffd', 'FFD6B6', 1, '20000000154', 'ffd@FFD.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (164, NULL, 'b39fad155', 'pwdb39', 'B39FAD', 2, '30000000155', 'b39@B39.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (165, NULL, '079306156', 'pwd079', '079306', 3, '30000000156', '079@079.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (166, NULL, 'ed1bc3157', 'pwded1', 'ED1BC3', 3, '50000000157', 'ed1@ED1.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (167, NULL, '01c3cd158', 'pwd01c', '01C3CD', 3, '90000000158', '01c@01C.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (168, NULL, '7832b5159', 'pwd783', '7832B5', 3, '90000000159', '783@783.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (169, NULL, '94abde160', 'pwd94a', '94ABDE', 1, '50000000160', '94a@94A.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (170, NULL, '3a2606161', 'pwd3a2', '3A2606', 1, '80000000161', '3a2@3A2.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (171, NULL, 'a1e4df162', 'pwda1e', 'A1E4DF', 3, '60000000162', 'a1e@A1E.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (172, NULL, '1a25f9163', 'pwd1a2', '1A25F9', 3, '10000000163', '1a2@1A2.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (173, NULL, 'f4af2b164', 'pwdf4a', 'F4AF2B', 3, '40000000164', 'f4a@F4A.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (174, NULL, '42d461165', 'pwd42d', '42D461', 2, '20000000165', '42d@42D.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (175, NULL, '374fb6166', 'pwd374', '普通用户175', 3, '30000000166', '374@374.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (176, NULL, '3b154a167', 'pwd3b1', '3B154A', 3, '10000000167', '3b1@3B1.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (177, NULL, '56eb87168', 'pwd56e', '56EB87', 1, '40000000168', '56e@56E.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (178, NULL, 'b04d69169', 'pwdb04', 'B04D69', 3, '90000000169', 'b04@B04.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (179, NULL, '0b9ff4170', 'pwd0b9', '0B9FF4', 3, '40000000170', '0b9@0B9.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (180, NULL, '57c215171', 'pwd57c', '57C215', 1, '90000000171', '57c@57C.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (181, NULL, '88f650172', 'pwd88f', '88F650', 3, '80000000172', '88f@88F.com', '2021-01-12 12:47:01', '2021-01-12 12:47:01', '2021-01-12 12:47:01', 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', NULL);
INSERT INTO `ems_user` VALUES (209, NULL, '测试多对多修改', '1', '测试', 1, '1', '1', '2021-01-15 12:20:03', NULL, NULL, 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', '1');
INSERT INTO `ems_user` VALUES (211, NULL, 'd', 'd', 'd', 3, 'd', 'd', '2021-01-15 12:49:01', NULL, NULL, 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', 'd');
INSERT INTO `ems_user` VALUES (212, NULL, 'sss', 'sss', 'sss', 1, 'sss', 'sss', '2021-01-15 12:50:00', NULL, NULL, 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', 'sss');
INSERT INTO `ems_user` VALUES (216, NULL, 'jin', 'jin', '金', 1, '18402894534', 'jin@jin.com', '2021-01-21 08:11:18', NULL, NULL, 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', '金jin');
INSERT INTO `ems_user` VALUES (217, 5, 'ourEarth', 'earth123', '地球', 2, '18402894534', 'earth@earth.com', '2021-01-22 14:08:46', NULL, NULL, 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', '我是地球');
INSERT INTO `ems_user` VALUES (234, 5, 'jiayoudj', '654321a', '邓佳啊啊啊', 1, '18402894534', 'd@j.com', '2021-03-02 01:49:57', NULL, NULL, 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', '暂无_ADMIN');
INSERT INTO `ems_user` VALUES (235, NULL, 'yueyunpeng', '654321a', '岳云鹏', 1, '18402894534', 'yyp@dys.com', '2021-03-07 03:58:16', NULL, NULL, 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', '我是岳云鹏_VISITOR');
INSERT INTO `ems_user` VALUES (265, NULL, 'hellomt', '654321a', '你好明天', 1, '18402894534', '2@2.com', '2021-04-16 07:59:02', NULL, NULL, 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', '654321');
INSERT INTO `ems_user` VALUES (266, NULL, 'imnewuser', '654321a', '一个新用户', 1, '18402894534', '2663239386@qq.com', '2021-04-16 14:00:48', NULL, NULL, 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', '备注信息');
INSERT INTO `ems_user` VALUES (268, 1, 'addjump01', '654321a', '添加跳转', 1, '18402894534', '01@01.jump', '2021-04-21 02:24:29', NULL, NULL, 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', '');
INSERT INTO `ems_user` VALUES (269, 2, 'addjump02', '654321a', '添加跳转', 1, '18402894534', '02@02.jump', '2021-04-21 02:28:00', NULL, NULL, 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', '');
INSERT INTO `ems_user` VALUES (270, 3, 'addjump03', '654321a', '添加跳转', 1, '18402894534', '03@03.com', '2021-04-21 02:29:20', NULL, NULL, 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', '');
INSERT INTO `ems_user` VALUES (278, NULL, 'testRegister', '654321a', NULL, NULL, NULL, NULL, '2021-05-04 19:35:47', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `ems_user` VALUES (279, NULL, 'testRegister2', '654321a', NULL, NULL, NULL, NULL, '2021-05-04 19:38:04', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `ems_user` VALUES (280, NULL, 'testRegister3', '654321a', NULL, NULL, NULL, NULL, '2021-05-04 19:42:37', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `ems_user` VALUES (281, NULL, 'testRegister4', '654321a', '', NULL, NULL, '2663239386@qq.com', '2021-05-04 19:43:07', NULL, NULL, NULL, NULL, '成大17学生');
INSERT INTO `ems_user` VALUES (282, NULL, 'testRealName', '654321a', '测试真实姓名', 1, '18402894534', 'test@test.com', '2021-05-04 22:56:24', NULL, NULL, NULL, 'http://img.djosimon.top/6fcc16983e504998b694a2c884022921.png', NULL);
INSERT INTO `ems_user` VALUES (283, NULL, 'onePlainUser', '654321a', '一个普通用户', 1, '18402894534', 'r@r.com', '2021-05-06 13:58:56', NULL, NULL, NULL, 'http://img.djosimon.top/06ef15559dca4f7498280dbebcc685ed.png', NULL);
INSERT INTO `ems_user` VALUES (284, NULL, 'helloWorld', '654321a', '世界', 3, NULL, NULL, '2021-05-06 21:07:47', NULL, NULL, NULL, 'http://img.djosimon.top/06ef15559dca4f7498280dbebcc685ed.png', NULL);
INSERT INTO `ems_user` VALUES (285, 5, 'oneAdmin', '654321a', '一个管理员', 1, '18420894635', 'one@admin.com', '2021-05-06 21:12:14', NULL, NULL, 1, 'http://img.djosimon.top/3d720df516b049a297c384d5c9770514.png', '测试创建一个管理员，为他分配管理设备');
INSERT INTO `ems_user` VALUES (286, NULL, '123qfa', 'qwe13rfwe', 'asadqcas', 3, NULL, NULL, '2021-05-06 21:57:46', NULL, NULL, NULL, 'http://img.djosimon.top/06ef15559dca4f7498280dbebcc685ed.png', NULL);
INSERT INTO `ems_user` VALUES (287, NULL, '方方方', '12345a', '方方', 3, NULL, NULL, '2021-05-06 22:01:33', NULL, NULL, NULL, 'http://img.djosimon.top/06ef15559dca4f7498280dbebcc685ed.png', NULL);
INSERT INTO `ems_user` VALUES (288, 0, 'aaa', '12345b', '芳芳', 1, '18402894534', 'SuooHAN@QQ.COM', '2021-05-06 22:03:18', NULL, NULL, NULL, 'http://img.djosimon.top/06ef15559dca4f7498280dbebcc685ed.png', NULL);
INSERT INTO `ems_user` VALUES (289, NULL, '小明', 'xiaoming1', 'xiaoming', 3, NULL, NULL, '2021-05-06 23:20:32', NULL, NULL, NULL, 'http://img.djosimon.top/06ef15559dca4f7498280dbebcc685ed.png', NULL);

-- ----------------------------
-- Table structure for ems_user_per
-- ----------------------------
DROP TABLE IF EXISTS `ems_user_per`;
CREATE TABLE `ems_user_per`  (
  `user_per_id` int(0) NOT NULL AUTO_INCREMENT COMMENT '用户权限id',
  `user_id` int(0) NOT NULL COMMENT '用户id',
  `per_id` int(0) NOT NULL COMMENT '权限id',
  PRIMARY KEY (`user_per_id`) USING BTREE,
  INDEX `up_fk_userid`(`user_id`) USING BTREE,
  INDEX `up_fk_perid`(`per_id`) USING BTREE,
  CONSTRAINT `up_fk_perid` FOREIGN KEY (`per_id`) REFERENCES `ems_permission` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `up_fk_userid` FOREIGN KEY (`user_id`) REFERENCES `ems_user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for ems_user_role
-- ----------------------------
DROP TABLE IF EXISTS `ems_user_role`;
CREATE TABLE `ems_user_role`  (
  `id` int(0) NOT NULL AUTO_INCREMENT COMMENT '用户角色id',
  `user_id` int(0) NOT NULL COMMENT '用户id',
  `role_id` int(0) NOT NULL COMMENT '角色id',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 278 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of ems_user_role
-- ----------------------------
INSERT INTO `ems_user_role` VALUES (6, 3, 1);
INSERT INTO `ems_user_role` VALUES (32, 5, 2);
INSERT INTO `ems_user_role` VALUES (50, 217, 2);
INSERT INTO `ems_user_role` VALUES (51, 101, 1);
INSERT INTO `ems_user_role` VALUES (52, 102, 2);
INSERT INTO `ems_user_role` VALUES (55, 235, 1);
INSERT INTO `ems_user_role` VALUES (56, 175, 1);
INSERT INTO `ems_user_role` VALUES (59, 7, 1);
INSERT INTO `ems_user_role` VALUES (60, 15, 1);
INSERT INTO `ems_user_role` VALUES (61, 16, 1);
INSERT INTO `ems_user_role` VALUES (62, 17, 1);
INSERT INTO `ems_user_role` VALUES (63, 18, 1);
INSERT INTO `ems_user_role` VALUES (64, 19, 1);
INSERT INTO `ems_user_role` VALUES (65, 20, 1);
INSERT INTO `ems_user_role` VALUES (66, 21, 1);
INSERT INTO `ems_user_role` VALUES (67, 24, 1);
INSERT INTO `ems_user_role` VALUES (68, 25, 1);
INSERT INTO `ems_user_role` VALUES (69, 26, 1);
INSERT INTO `ems_user_role` VALUES (70, 27, 1);
INSERT INTO `ems_user_role` VALUES (71, 28, 1);
INSERT INTO `ems_user_role` VALUES (72, 29, 1);
INSERT INTO `ems_user_role` VALUES (73, 31, 1);
INSERT INTO `ems_user_role` VALUES (74, 32, 1);
INSERT INTO `ems_user_role` VALUES (75, 33, 1);
INSERT INTO `ems_user_role` VALUES (76, 34, 1);
INSERT INTO `ems_user_role` VALUES (77, 35, 1);
INSERT INTO `ems_user_role` VALUES (78, 36, 1);
INSERT INTO `ems_user_role` VALUES (79, 37, 1);
INSERT INTO `ems_user_role` VALUES (80, 38, 1);
INSERT INTO `ems_user_role` VALUES (81, 39, 1);
INSERT INTO `ems_user_role` VALUES (82, 41, 1);
INSERT INTO `ems_user_role` VALUES (83, 42, 1);
INSERT INTO `ems_user_role` VALUES (84, 43, 1);
INSERT INTO `ems_user_role` VALUES (85, 44, 1);
INSERT INTO `ems_user_role` VALUES (86, 45, 1);
INSERT INTO `ems_user_role` VALUES (87, 46, 1);
INSERT INTO `ems_user_role` VALUES (88, 47, 1);
INSERT INTO `ems_user_role` VALUES (89, 48, 1);
INSERT INTO `ems_user_role` VALUES (90, 49, 1);
INSERT INTO `ems_user_role` VALUES (91, 50, 1);
INSERT INTO `ems_user_role` VALUES (92, 51, 1);
INSERT INTO `ems_user_role` VALUES (93, 52, 1);
INSERT INTO `ems_user_role` VALUES (94, 53, 1);
INSERT INTO `ems_user_role` VALUES (95, 54, 1);
INSERT INTO `ems_user_role` VALUES (96, 55, 1);
INSERT INTO `ems_user_role` VALUES (97, 56, 1);
INSERT INTO `ems_user_role` VALUES (98, 57, 1);
INSERT INTO `ems_user_role` VALUES (99, 58, 1);
INSERT INTO `ems_user_role` VALUES (100, 59, 1);
INSERT INTO `ems_user_role` VALUES (101, 60, 1);
INSERT INTO `ems_user_role` VALUES (102, 61, 1);
INSERT INTO `ems_user_role` VALUES (103, 62, 1);
INSERT INTO `ems_user_role` VALUES (104, 63, 1);
INSERT INTO `ems_user_role` VALUES (105, 64, 1);
INSERT INTO `ems_user_role` VALUES (106, 65, 1);
INSERT INTO `ems_user_role` VALUES (107, 67, 1);
INSERT INTO `ems_user_role` VALUES (108, 68, 1);
INSERT INTO `ems_user_role` VALUES (109, 69, 1);
INSERT INTO `ems_user_role` VALUES (110, 70, 1);
INSERT INTO `ems_user_role` VALUES (111, 71, 1);
INSERT INTO `ems_user_role` VALUES (112, 72, 1);
INSERT INTO `ems_user_role` VALUES (113, 74, 1);
INSERT INTO `ems_user_role` VALUES (114, 75, 1);
INSERT INTO `ems_user_role` VALUES (115, 76, 1);
INSERT INTO `ems_user_role` VALUES (116, 77, 1);
INSERT INTO `ems_user_role` VALUES (117, 78, 1);
INSERT INTO `ems_user_role` VALUES (118, 79, 1);
INSERT INTO `ems_user_role` VALUES (119, 80, 1);
INSERT INTO `ems_user_role` VALUES (120, 81, 1);
INSERT INTO `ems_user_role` VALUES (121, 85, 1);
INSERT INTO `ems_user_role` VALUES (122, 86, 1);
INSERT INTO `ems_user_role` VALUES (123, 87, 1);
INSERT INTO `ems_user_role` VALUES (124, 88, 1);
INSERT INTO `ems_user_role` VALUES (125, 89, 1);
INSERT INTO `ems_user_role` VALUES (126, 90, 1);
INSERT INTO `ems_user_role` VALUES (127, 94, 1);
INSERT INTO `ems_user_role` VALUES (128, 96, 1);
INSERT INTO `ems_user_role` VALUES (129, 97, 1);
INSERT INTO `ems_user_role` VALUES (130, 98, 1);
INSERT INTO `ems_user_role` VALUES (131, 99, 1);
INSERT INTO `ems_user_role` VALUES (132, 100, 1);
INSERT INTO `ems_user_role` VALUES (133, 101, 1);
INSERT INTO `ems_user_role` VALUES (134, 108, 1);
INSERT INTO `ems_user_role` VALUES (136, 112, 1);
INSERT INTO `ems_user_role` VALUES (137, 113, 1);
INSERT INTO `ems_user_role` VALUES (138, 114, 1);
INSERT INTO `ems_user_role` VALUES (139, 116, 1);
INSERT INTO `ems_user_role` VALUES (140, 117, 1);
INSERT INTO `ems_user_role` VALUES (141, 120, 1);
INSERT INTO `ems_user_role` VALUES (142, 122, 1);
INSERT INTO `ems_user_role` VALUES (143, 124, 1);
INSERT INTO `ems_user_role` VALUES (144, 125, 1);
INSERT INTO `ems_user_role` VALUES (145, 126, 1);
INSERT INTO `ems_user_role` VALUES (146, 127, 1);
INSERT INTO `ems_user_role` VALUES (147, 128, 1);
INSERT INTO `ems_user_role` VALUES (148, 129, 1);
INSERT INTO `ems_user_role` VALUES (149, 130, 1);
INSERT INTO `ems_user_role` VALUES (150, 131, 1);
INSERT INTO `ems_user_role` VALUES (151, 132, 1);
INSERT INTO `ems_user_role` VALUES (152, 133, 1);
INSERT INTO `ems_user_role` VALUES (153, 136, 1);
INSERT INTO `ems_user_role` VALUES (154, 137, 1);
INSERT INTO `ems_user_role` VALUES (155, 138, 1);
INSERT INTO `ems_user_role` VALUES (156, 139, 1);
INSERT INTO `ems_user_role` VALUES (157, 140, 1);
INSERT INTO `ems_user_role` VALUES (158, 141, 1);
INSERT INTO `ems_user_role` VALUES (159, 142, 1);
INSERT INTO `ems_user_role` VALUES (160, 143, 1);
INSERT INTO `ems_user_role` VALUES (161, 144, 1);
INSERT INTO `ems_user_role` VALUES (162, 145, 1);
INSERT INTO `ems_user_role` VALUES (163, 146, 1);
INSERT INTO `ems_user_role` VALUES (164, 147, 1);
INSERT INTO `ems_user_role` VALUES (165, 148, 1);
INSERT INTO `ems_user_role` VALUES (166, 149, 1);
INSERT INTO `ems_user_role` VALUES (167, 150, 1);
INSERT INTO `ems_user_role` VALUES (168, 151, 1);
INSERT INTO `ems_user_role` VALUES (169, 152, 1);
INSERT INTO `ems_user_role` VALUES (170, 153, 1);
INSERT INTO `ems_user_role` VALUES (171, 154, 1);
INSERT INTO `ems_user_role` VALUES (172, 155, 1);
INSERT INTO `ems_user_role` VALUES (173, 156, 1);
INSERT INTO `ems_user_role` VALUES (174, 157, 1);
INSERT INTO `ems_user_role` VALUES (175, 158, 1);
INSERT INTO `ems_user_role` VALUES (176, 159, 1);
INSERT INTO `ems_user_role` VALUES (177, 160, 1);
INSERT INTO `ems_user_role` VALUES (178, 161, 1);
INSERT INTO `ems_user_role` VALUES (179, 162, 1);
INSERT INTO `ems_user_role` VALUES (180, 163, 1);
INSERT INTO `ems_user_role` VALUES (181, 164, 1);
INSERT INTO `ems_user_role` VALUES (182, 165, 1);
INSERT INTO `ems_user_role` VALUES (183, 166, 1);
INSERT INTO `ems_user_role` VALUES (184, 167, 1);
INSERT INTO `ems_user_role` VALUES (185, 168, 1);
INSERT INTO `ems_user_role` VALUES (186, 169, 1);
INSERT INTO `ems_user_role` VALUES (187, 170, 1);
INSERT INTO `ems_user_role` VALUES (188, 171, 1);
INSERT INTO `ems_user_role` VALUES (189, 172, 1);
INSERT INTO `ems_user_role` VALUES (190, 173, 1);
INSERT INTO `ems_user_role` VALUES (191, 174, 1);
INSERT INTO `ems_user_role` VALUES (192, 176, 1);
INSERT INTO `ems_user_role` VALUES (193, 177, 1);
INSERT INTO `ems_user_role` VALUES (194, 178, 1);
INSERT INTO `ems_user_role` VALUES (195, 179, 1);
INSERT INTO `ems_user_role` VALUES (196, 180, 1);
INSERT INTO `ems_user_role` VALUES (197, 181, 1);
INSERT INTO `ems_user_role` VALUES (198, 209, 1);
INSERT INTO `ems_user_role` VALUES (199, 211, 1);
INSERT INTO `ems_user_role` VALUES (200, 212, 1);
INSERT INTO `ems_user_role` VALUES (201, 216, 1);
INSERT INTO `ems_user_role` VALUES (202, 103, 3);
INSERT INTO `ems_user_role` VALUES (235, 266, 1);
INSERT INTO `ems_user_role` VALUES (236, 265, 1);
INSERT INTO `ems_user_role` VALUES (238, 268, 2);
INSERT INTO `ems_user_role` VALUES (239, 269, 2);
INSERT INTO `ems_user_role` VALUES (240, 270, 2);
INSERT INTO `ems_user_role` VALUES (247, 234, 3);
INSERT INTO `ems_user_role` VALUES (248, 234, 1);
INSERT INTO `ems_user_role` VALUES (249, 234, 2);
INSERT INTO `ems_user_role` VALUES (251, 2, 1);
INSERT INTO `ems_user_role` VALUES (252, 2, 2);
INSERT INTO `ems_user_role` VALUES (253, 4, 1);
INSERT INTO `ems_user_role` VALUES (255, 107, 1);
INSERT INTO `ems_user_role` VALUES (258, 1, 3);
INSERT INTO `ems_user_role` VALUES (259, 1, 1);
INSERT INTO `ems_user_role` VALUES (260, 1, 2);
INSERT INTO `ems_user_role` VALUES (261, 278, 1);
INSERT INTO `ems_user_role` VALUES (262, 279, 1);
INSERT INTO `ems_user_role` VALUES (263, 280, 1);
INSERT INTO `ems_user_role` VALUES (264, 281, 1);
INSERT INTO `ems_user_role` VALUES (266, 282, 1);
INSERT INTO `ems_user_role` VALUES (269, 283, 1);
INSERT INTO `ems_user_role` VALUES (270, 284, 1);
INSERT INTO `ems_user_role` VALUES (271, 285, 2);
INSERT INTO `ems_user_role` VALUES (272, 286, 1);
INSERT INTO `ems_user_role` VALUES (273, 287, 1);
INSERT INTO `ems_user_role` VALUES (277, 288, 1);
INSERT INTO `ems_user_role` VALUES (278, 289, 1);

SET FOREIGN_KEY_CHECKS = 1;
