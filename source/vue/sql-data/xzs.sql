/*
 Navicat Premium Data Transfer

 Source Server         : mysql-localhost
 Source Server Type    : MySQL
 Source Server Version : 50616 (5.6.16)
 Source Host           : localhost:3306
 Source Schema         : xzs

 Target Server Type    : MySQL
 Target Server Version : 50616 (5.6.16)
 File Encoding         : 65001

 Date: 12/12/2025 17:06:37
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for t_exam_paper
-- ----------------------------
DROP TABLE IF EXISTS `t_exam_paper`;
CREATE TABLE `t_exam_paper`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `subject_id` int(11) NULL DEFAULT NULL,
  `paper_type` int(11) NULL DEFAULT NULL,
  `grade_level` int(11) NULL DEFAULT NULL,
  `score` int(11) NULL DEFAULT NULL,
  `question_count` int(11) NULL DEFAULT NULL,
  `suggest_time` int(11) NULL DEFAULT NULL,
  `limit_start_time` datetime NULL DEFAULT NULL,
  `limit_end_time` datetime NULL DEFAULT NULL,
  `frame_text_content_id` int(11) NULL DEFAULT NULL,
  `create_user` int(11) NULL DEFAULT NULL,
  `create_time` datetime NULL DEFAULT NULL,
  `deleted` bit(1) NULL DEFAULT NULL,
  `task_exam_id` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of t_exam_paper
-- ----------------------------
INSERT INTO `t_exam_paper` VALUES (1, '期末测试', 1, 6, 12, 100, 1, 5, NULL, NULL, 2, 2, '2025-12-12 16:38:07', b'0', 1);
INSERT INTO `t_exam_paper` VALUES (2, '期中测试', 1, 4, 12, 200, 2, 10, '2025-12-12 00:00:00', '2026-01-01 00:00:00', 4, 2, '2025-12-12 17:00:28', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (3, '数学单元测试', 3, 1, 12, 150, 3, 60, '2025-12-01 08:00:00', '2025-12-31 18:00:00', 25, 2, '2025-12-01 08:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (4, '语文阅读理解', 6, 1, 12, 120, 4, 90, '2025-12-02 09:00:00', '2025-12-30 17:00:00', 26, 2, '2025-12-02 09:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (5, '英语听力测试', 8, 1, 12, 100, 5, 45, '2025-12-03 10:00:00', '2025-12-29 16:00:00', 27, 13, '2025-12-03 10:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (6, '物理实验考核', 10, 4, 12, 150, 4, 90, '2025-12-04 14:00:00', '2025-12-28 18:00:00', 28, 13, '2025-12-04 14:00:00', b'0', 2);
INSERT INTO `t_exam_paper` VALUES (7, '化学综合评价', 12, 1, 12, 130, 5, 75, '2025-12-05 08:30:00', '2025-12-27 17:30:00', 29, 14, '2025-12-05 08:30:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (8, '生物知识竞赛', 14, 6, 12, 200, 6, 120, NULL, NULL, 30, 14, '2025-12-06 09:00:00', b'0', 3);
INSERT INTO `t_exam_paper` VALUES (9, '政治时事分析', 16, 1, 12, 100, 4, 60, '2025-12-07 10:00:00', '2025-12-26 16:00:00', 31, 15, '2025-12-07 10:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (10, '地理综合测试', 18, 1, 12, 110, 5, 70, '2025-12-08 11:00:00', '2025-12-25 17:00:00', 32, 15, '2025-12-08 11:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (11, '高二数学月考', 4, 4, 11, 150, 6, 90, '2025-12-09 08:00:00', '2025-12-24 18:00:00', 33, 13, '2025-12-09 08:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (12, '高一历史周测', 2, 1, 10, 100, 5, 50, '2025-12-10 09:00:00', '2025-12-23 17:00:00', 34, 2, '2025-12-10 09:00:00', b'0', NULL);

-- ----------------------------
-- Table structure for t_exam_paper_answer
-- ----------------------------
DROP TABLE IF EXISTS `t_exam_paper_answer`;
CREATE TABLE `t_exam_paper_answer`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `exam_paper_id` int(11) NULL DEFAULT NULL,
  `paper_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `paper_type` int(11) NULL DEFAULT NULL,
  `subject_id` int(11) NULL DEFAULT NULL,
  `system_score` int(11) NULL DEFAULT NULL,
  `user_score` int(11) NULL DEFAULT NULL,
  `paper_score` int(11) NULL DEFAULT NULL,
  `question_correct` int(11) NULL DEFAULT NULL,
  `question_count` int(11) NULL DEFAULT NULL,
  `do_time` int(11) NULL DEFAULT NULL,
  `status` int(11) NULL DEFAULT NULL,
  `create_user` int(11) NULL DEFAULT NULL,
  `create_time` datetime NULL DEFAULT NULL,
  `task_exam_id` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 17 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of t_exam_paper_answer
-- ----------------------------
INSERT INTO `t_exam_paper_answer` VALUES (1, 1, '期末测试', 6, 1, 0, 0, 100, 0, 1, 3, 2, 1, '2025-12-12 17:04:54', 1);
INSERT INTO `t_exam_paper_answer` VALUES (2, 2, '期中测试', 4, 1, 200, 200, 200, 2, 2, 5, 2, 1, '2025-12-12 17:05:06', NULL);
INSERT INTO `t_exam_paper_answer` VALUES (3, 3, '数学单元测试', 1, 3, 120, 120, 150, 2, 3, 50, 2, 1, '2025-12-01 10:30:00', NULL);
INSERT INTO `t_exam_paper_answer` VALUES (4, 3, '数学单元测试', 1, 3, 135, 135, 150, 3, 3, 55, 2, 1, '2025-12-01 11:15:00', NULL);
INSERT INTO `t_exam_paper_answer` VALUES (5, 4, '语文阅读理解', 1, 6, 95, 95, 120, 3, 4, 80, 2, 1, '2025-12-02 10:30:00', NULL);
INSERT INTO `t_exam_paper_answer` VALUES (6, 4, '语文阅读理解', 1, 6, 108, 108, 120, 4, 4, 85, 2, 1, '2025-12-02 11:20:00', NULL);
INSERT INTO `t_exam_paper_answer` VALUES (7, 5, '英语听力测试', 1, 8, 85, 85, 100, 4, 5, 40, 2, 1, '2025-12-03 11:00:00', NULL);
INSERT INTO `t_exam_paper_answer` VALUES (8, 5, '英语听力测试', 1, 8, 92, 92, 100, 5, 5, 42, 2, 1, '2025-12-03 11:45:00', NULL);
INSERT INTO `t_exam_paper_answer` VALUES (9, 6, '物理实验考核', 4, 10, 130, 130, 150, 3, 4, 85, 2, 1, '2025-12-04 15:30:00', 2);
INSERT INTO `t_exam_paper_answer` VALUES (10, 6, '物理实验考核', 4, 10, 142, 142, 150, 4, 4, 88, 2, 1, '2025-12-04 16:00:00', 2);
INSERT INTO `t_exam_paper_answer` VALUES (11, 7, '化学综合评价', 1, 12, 110, 110, 130, 4, 5, 70, 2, 1, '2025-12-05 10:00:00', NULL);
INSERT INTO `t_exam_paper_answer` VALUES (12, 8, '生物知识竞赛', 6, 14, 175, 175, 200, 5, 6, 115, 2, 1, '2025-12-06 11:00:00', 3);
INSERT INTO `t_exam_paper_answer` VALUES (13, 9, '政治时事分析', 1, 16, 88, 88, 100, 3, 4, 55, 2, 1, '2025-12-07 11:30:00', NULL);
INSERT INTO `t_exam_paper_answer` VALUES (14, 10, '地理综合测试', 1, 18, 98, 98, 110, 4, 5, 65, 2, 1, '2025-12-08 12:30:00', NULL);
INSERT INTO `t_exam_paper_answer` VALUES (15, 11, '高二数学月考', 4, 4, 138, 138, 150, 5, 6, 87, 2, 1, '2025-12-09 10:00:00', NULL);
INSERT INTO `t_exam_paper_answer` VALUES (16, 12, '高一历史周测', 1, 2, 85, 85, 100, 4, 5, 48, 2, 1, '2025-12-10 10:30:00', NULL);

-- ----------------------------
-- Table structure for t_exam_paper_question_customer_answer
-- ----------------------------
DROP TABLE IF EXISTS `t_exam_paper_question_customer_answer`;
CREATE TABLE `t_exam_paper_question_customer_answer`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `question_id` int(11) NULL DEFAULT NULL,
  `exam_paper_id` int(11) NULL DEFAULT NULL,
  `exam_paper_answer_id` int(11) NULL DEFAULT NULL,
  `question_type` int(11) NULL DEFAULT NULL,
  `subject_id` int(11) NULL DEFAULT NULL,
  `customer_score` int(11) NULL DEFAULT NULL,
  `question_score` int(11) NULL DEFAULT NULL,
  `question_text_content_id` int(11) NULL DEFAULT NULL,
  `answer` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `text_content_id` int(11) NULL DEFAULT NULL,
  `do_right` bit(1) NULL DEFAULT NULL,
  `create_user` int(11) NULL DEFAULT NULL,
  `create_time` datetime NULL DEFAULT NULL,
  `item_order` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of t_exam_paper_question_customer_answer
-- ----------------------------
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (1, 1, 1, 1, 1, 1, 0, 100, 1, 'B', NULL, b'0', 1, '2025-12-12 17:04:54', 1);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (2, 2, 2, 2, 1, 1, 100, 100, 3, 'B', NULL, b'1', 1, '2025-12-12 17:05:06', 1);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (3, 1, 2, 2, 1, 1, 100, 100, 1, 'C', NULL, b'1', 1, '2025-12-12 17:05:06', 2);

-- ----------------------------
-- Table structure for t_message
-- ----------------------------
DROP TABLE IF EXISTS `t_message`;
CREATE TABLE `t_message`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `content` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `create_time` datetime NULL DEFAULT NULL,
  `send_user_id` int(11) NULL DEFAULT NULL,
  `send_user_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `send_real_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `receive_user_count` int(11) NULL DEFAULT NULL,
  `read_count` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of t_message
-- ----------------------------
INSERT INTO `t_message` VALUES (1, '准备考试啦', '准备考试啦', '2025-12-12 16:38:53', 2, 'admin', '管理员', 1, 0);
INSERT INTO `t_message` VALUES (2, '数学测试通知', '本周五上午将进行数学单元测试，请同学们准备好相关工具', '2025-12-01 08:00:00', 2, 'admin', '管理员', 15, 8);
INSERT INTO `t_message` VALUES (3, '语文作业提交提醒', '请各位同学在本周日前提交语文阅读理解作业', '2025-12-02 09:00:00', 13, 'teacher1', '王老师', 20, 15);
INSERT INTO `t_message` VALUES (4, '英语听力练习', '明天将进行英语听力测试，请同学们多加练习', '2025-12-03 10:00:00', 14, 'teacher2', '李老师', 18, 12);
INSERT INTO `t_message` VALUES (5, '物理实验安排', '下周一下午进行物理实验考核，请提前处理实验报告', '2025-12-04 14:00:00', 13, 'teacher1', '王老师', 12, 10);
INSERT INTO `t_message` VALUES (6, '化学竞赛选拔', '欢迎对化学感兴趣的同学报名参加化学知识竞赛', '2025-12-05 08:30:00', 14, 'teacher2', '李老师', 25, 18);
INSERT INTO `t_message` VALUES (7, '生物课外活动', '下周四组织生物科普讲座，欢迎同学们积极参与', '2025-12-06 09:00:00', 15, 'teacher3', '张老师', 30, 22);
INSERT INTO `t_message` VALUES (8, '政治时事评论', '本周进行政治时事分析考试，请关注最近时事热点', '2025-12-07 10:00:00', 16, 'teacher4', '陈老师', 15, 11);
INSERT INTO `t_message` VALUES (9, '地理实践课', '下周三进行地理实践课，请带好地图册和文具', '2025-12-08 11:00:00', 17, 'teacher5', '赵老师', 20, 16);
INSERT INTO `t_message` VALUES (10, '期末考试安排', '期末考试即将来临，请同学们做好复习准备，具体考试时间请关注通知', '2025-12-09 08:00:00', 2, 'admin', '管理员', 50, 35);

-- ----------------------------
-- Table structure for t_message_user
-- ----------------------------
DROP TABLE IF EXISTS `t_message_user`;
CREATE TABLE `t_message_user`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `message_id` int(11) NULL DEFAULT NULL,
  `receive_user_id` int(11) NULL DEFAULT NULL,
  `receive_user_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `receive_real_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `readed` bit(1) NULL DEFAULT NULL,
  `create_time` datetime NULL DEFAULT NULL,
  `read_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of t_message_user
-- ----------------------------
INSERT INTO `t_message_user` VALUES (1, 1, 1, 'student', '学生', b'0', '2025-12-12 16:38:53', NULL);

-- ----------------------------
-- Table structure for t_question
-- ----------------------------
DROP TABLE IF EXISTS `t_question`;
CREATE TABLE `t_question`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `question_type` int(11) NULL DEFAULT NULL,
  `subject_id` int(11) NULL DEFAULT NULL,
  `score` int(11) NULL DEFAULT NULL,
  `grade_level` int(11) NULL DEFAULT NULL,
  `difficult` int(11) NULL DEFAULT NULL,
  `correct` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `info_text_content_id` int(11) NULL DEFAULT NULL,
  `create_user` int(11) NULL DEFAULT NULL,
  `status` int(11) NULL DEFAULT NULL,
  `create_time` datetime NULL DEFAULT NULL,
  `deleted` bit(1) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 21 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of t_question
-- ----------------------------
INSERT INTO `t_question` VALUES (1, 1, 1, 100, 12, 3, 'C', 1, 2, 1, '2025-12-12 16:37:17', b'0');
INSERT INTO `t_question` VALUES (2, 1, 1, 100, 12, 4, 'B', 3, 2, 1, '2025-12-12 16:55:23', b'0');
INSERT INTO `t_question` VALUES (3, 1, 3, 100, 12, 3, 'D', 7, 2, 1, '2025-12-01 10:15:30', b'0');
INSERT INTO `t_question` VALUES (4, 1, 3, 100, 12, 4, 'A', 8, 2, 1, '2025-12-01 11:20:45', b'0');
INSERT INTO `t_question` VALUES (5, 1, 6, 80, 12, 3, 'C', 9, 2, 1, '2025-12-02 09:30:20', b'0');
INSERT INTO `t_question` VALUES (6, 1, 6, 80, 12, 2, 'B', 10, 2, 1, '2025-12-02 10:45:15', b'0');
INSERT INTO `t_question` VALUES (7, 1, 8, 90, 12, 3, 'A', 11, 2, 1, '2025-12-03 14:20:30', b'0');
INSERT INTO `t_question` VALUES (8, 1, 8, 90, 12, 4, 'D', 12, 2, 1, '2025-12-03 15:35:40', b'0');
INSERT INTO `t_question` VALUES (9, 1, 10, 100, 12, 5, 'C', 13, 2, 1, '2025-12-04 08:15:25', b'0');
INSERT INTO `t_question` VALUES (10, 1, 10, 100, 12, 4, 'B', 14, 2, 1, '2025-12-04 09:40:50', b'0');
INSERT INTO `t_question` VALUES (11, 1, 12, 100, 12, 3, 'A', 15, 2, 1, '2025-12-05 10:25:35', b'0');
INSERT INTO `t_question` VALUES (12, 1, 12, 100, 12, 4, 'D', 16, 2, 1, '2025-12-05 11:50:20', b'0');
INSERT INTO `t_question` VALUES (13, 1, 14, 90, 12, 3, 'B', 17, 2, 1, '2025-12-06 13:30:45', b'0');
INSERT INTO `t_question` VALUES (14, 1, 14, 90, 12, 2, 'C', 18, 2, 1, '2025-12-06 14:15:30', b'0');
INSERT INTO `t_question` VALUES (15, 1, 16, 80, 12, 3, 'A', 19, 2, 1, '2025-12-07 09:20:15', b'0');
INSERT INTO `t_question` VALUES (16, 1, 16, 80, 12, 4, 'D', 20, 2, 1, '2025-12-07 10:35:40', b'0');
INSERT INTO `t_question` VALUES (17, 1, 18, 85, 12, 3, 'C', 21, 2, 1, '2025-12-08 11:45:25', b'0');
INSERT INTO `t_question` VALUES (18, 1, 18, 85, 12, 2, 'B', 22, 2, 1, '2025-12-08 13:20:50', b'0');
INSERT INTO `t_question` VALUES (19, 1, 4, 95, 11, 3, 'A', 23, 13, 1, '2025-12-09 08:30:15', b'0');
INSERT INTO `t_question` VALUES (20, 1, 4, 95, 11, 4, 'C', 24, 13, 1, '2025-12-09 09:50:30', b'0');

-- ----------------------------
-- Table structure for t_subject
-- ----------------------------
DROP TABLE IF EXISTS `t_subject`;
CREATE TABLE `t_subject`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `level` int(11) NULL DEFAULT NULL,
  `level_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `item_order` int(11) NULL DEFAULT NULL,
  `deleted` bit(1) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 21 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of t_subject
-- ----------------------------
INSERT INTO `t_subject` VALUES (1, '历史', 12, '高三', 1, b'0');
INSERT INTO `t_subject` VALUES (2, '历史', 10, '高一', 2, b'0');
INSERT INTO `t_subject` VALUES (3, '数学', 12, '高三', 3, b'0');
INSERT INTO `t_subject` VALUES (4, '数学', 11, '高二', 4, b'0');
INSERT INTO `t_subject` VALUES (5, '数学', 10, '高一', 5, b'0');
INSERT INTO `t_subject` VALUES (6, '语文', 12, '高三', 6, b'0');
INSERT INTO `t_subject` VALUES (7, '语文', 11, '高二', 7, b'0');
INSERT INTO `t_subject` VALUES (8, '英语', 12, '高三', 8, b'0');
INSERT INTO `t_subject` VALUES (9, '英语', 11, '高二', 9, b'0');
INSERT INTO `t_subject` VALUES (10, '物理', 12, '高三', 10, b'0');
INSERT INTO `t_subject` VALUES (11, '物理', 11, '高二', 11, b'0');
INSERT INTO `t_subject` VALUES (12, '化学', 12, '高三', 12, b'0');
INSERT INTO `t_subject` VALUES (13, '化学', 11, '高二', 13, b'0');
INSERT INTO `t_subject` VALUES (14, '生物', 12, '高三', 14, b'0');
INSERT INTO `t_subject` VALUES (15, '生物', 11, '高二', 15, b'0');
INSERT INTO `t_subject` VALUES (16, '政治', 12, '高三', 16, b'0');
INSERT INTO `t_subject` VALUES (17, '政治', 11, '高二', 17, b'0');
INSERT INTO `t_subject` VALUES (18, '地理', 12, '高三', 18, b'0');
INSERT INTO `t_subject` VALUES (19, '地理', 11, '高二', 19, b'0');
INSERT INTO `t_subject` VALUES (20, '计算机', 12, '高三', 20, b'0');

-- ----------------------------
-- Table structure for t_task_exam
-- ----------------------------
DROP TABLE IF EXISTS `t_task_exam`;
CREATE TABLE `t_task_exam`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `grade_level` int(11) NULL DEFAULT NULL,
  `frame_text_content_id` int(11) NULL DEFAULT NULL,
  `create_user` int(11) NULL DEFAULT NULL,
  `create_time` datetime NULL DEFAULT NULL,
  `deleted` bit(1) NULL DEFAULT NULL,
  `create_user_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of t_task_exam
-- ----------------------------
INSERT INTO `t_task_exam` VALUES (1, '期末测试任务', 12, 5, 2, '2025-12-12 17:02:54', b'0', 'admin');
INSERT INTO `t_task_exam` VALUES (2, '物理实验任务', 12, 35, 13, '2025-12-04 14:00:00', b'0', 'teacher1');
INSERT INTO `t_task_exam` VALUES (3, '生物竞赛任务', 12, 36, 14, '2025-12-06 09:00:00', b'0', 'teacher2');

-- ----------------------------
-- Table structure for t_task_exam_customer_answer
-- ----------------------------
DROP TABLE IF EXISTS `t_task_exam_customer_answer`;
CREATE TABLE `t_task_exam_customer_answer`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `task_exam_id` int(11) NULL DEFAULT NULL,
  `create_user` int(11) NULL DEFAULT NULL,
  `create_time` datetime NULL DEFAULT NULL,
  `text_content_id` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of t_task_exam_customer_answer
-- ----------------------------
INSERT INTO `t_task_exam_customer_answer` VALUES (1, 1, 1, '2025-12-12 17:04:54', 6);
INSERT INTO `t_task_exam_customer_answer` VALUES (2, 2, 7, '2025-12-04 15:30:00', 37);
INSERT INTO `t_task_exam_customer_answer` VALUES (3, 2, 11, '2025-12-04 16:00:00', 38);
INSERT INTO `t_task_exam_customer_answer` VALUES (4, 3, 12, '2025-12-06 11:00:00', 39);

-- ----------------------------
-- Table structure for t_text_content
-- ----------------------------
DROP TABLE IF EXISTS `t_text_content`;
CREATE TABLE `t_text_content`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `create_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 40 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of t_text_content
-- ----------------------------
INSERT INTO `t_text_content` VALUES (1, '{\"titleContent\":\"1954 年 9 月，第一届全国人民代表大会第一次会议在北京召开。这次会议的召开标志着（）\",\"analyze\":\"<ul class=\\\"auto-hide-last-sibling-br\\\" style=\\\"outline: none; -webkit-font-smoothing: antialiased; box-sizing: border-box; -webkit-tap-highlight-color: rgba(0, 0, 0, 0); border: 0px solid; margin-top: var(--md-box-ul-margin-top); margin-right: var(--md-box-ul-margin-right); margin-bottom: var(--md-box-ul-margin-bottom); margin-left: var(--md-box-ul-margin-left); padding-top: var(--md-box-ul-padding-top); padding-right: var(--md-box-ul-padding-right); padding-bottom: var(--md-box-ul-padding-bottom); padding-left: var(--md-box-ul-padding-left); list-style: none; overflow-anchor: auto; font-family: Inter, -apple-system, BlinkMacSystemFont, &quot;Segoe UI&quot;, &quot;PingFang SC&quot;, &quot;Hiragino Sans GB&quot;, &quot;Microsoft YaHei&quot;, &quot;Helvetica Neue&quot;, Helvetica, Arial, sans-serif; white-space: normal; background-color: rgb(255, 255, 255);\\\"><li><span style=\\\"outline: none; -webkit-font-smoothing: antialiased; box-sizing: border-box; -webkit-tap-highlight-color: ; border: 0px solid; margin: 0px; padding: 0px; font-weight: var(--md-box-body-strong-font-weight); color: var(--md-box-samantha-deep-text-color) !important; font-size: var(--md-box-samantha-normal-text-font-size); line-height: var(--md-box-samantha-normal-text-line-height); overflow-anchor: auto;\\\">A 选项错误</span>：新民主主义革命基本胜利的标志是 1949 年中华人民共和国的成立。</li><li><span style=\\\"outline: none; -webkit-font-smoothing: antialiased; box-sizing: border-box; -webkit-tap-highlight-color: ; border: 0px solid; margin: 0px; padding: 0px; font-weight: var(--md-box-body-strong-font-weight); color: var(--md-box-samantha-deep-text-color) !important; font-size: var(--md-box-samantha-normal-text-font-size); line-height: var(--md-box-samantha-normal-text-line-height); overflow-anchor: auto;\\\">B 选项错误</span>：社会主义制度在我国基本建立的标志是 1956 年底三大改造的基本完成。</li><li><span style=\\\"outline: none; -webkit-font-smoothing: antialiased; box-sizing: border-box; -webkit-tap-highlight-color: ; border: 0px solid; margin: 0px; padding: 0px; font-weight: var(--md-box-body-strong-font-weight); color: var(--md-box-samantha-deep-text-color) !important; font-size: var(--md-box-samantha-normal-text-font-size); line-height: var(--md-box-samantha-normal-text-line-height); overflow-anchor: auto;\\\">C 选项正确</span>：第一届全国人大一次会议通过了《中华人民共和国宪法》，确立了人民代表大会制度为我国的根本政治制度。</li><li><span style=\\\"outline: none; -webkit-font-smoothing: antialiased; box-sizing: border-box; -webkit-tap-highlight-color: ; border: 0px solid; margin: 0px; padding: 0px; font-weight: var(--md-box-body-strong-font-weight); color: var(--md-box-samantha-deep-text-color) !important; font-size: var(--md-box-samantha-normal-text-font-size); line-height: var(--md-box-samantha-normal-text-line-height); overflow-anchor: auto;\\\">D 选项错误</span>：社会主义市场经济体制初步建立的标志是 20 世纪末我国社会主义商品市场体系基本形成。</li></ul>\",\"questionItemObjects\":[{\"prefix\":\"A\",\"content\":\"<span style=\\\"color: rgba(0, 0, 0, 0.85); font-family: Inter, -apple-system, BlinkMacSystemFont, &quot;Segoe UI&quot;, &quot;PingFang SC&quot;, &quot;Hiragino Sans GB&quot;, &quot;Microsoft YaHei&quot;, &quot;Helvetica Neue&quot;, Helvetica, Arial, sans-serif; background-color: #FFFFFF;\\\">新民主主义革命的基本胜利</span>\",\"score\":null,\"itemUuid\":null},{\"prefix\":\"B\",\"content\":\"<span style=\\\"color: rgba(0, 0, 0, 0.85); font-family: Inter, -apple-system, BlinkMacSystemFont, &quot;Segoe UI&quot;, &quot;PingFang SC&quot;, &quot;Hiragino Sans GB&quot;, &quot;Microsoft YaHei&quot;, &quot;Helvetica Neue&quot;, Helvetica, Arial, sans-serif; background-color: #FFFFFF;\\\">社会主义制度在我国基本建立</span>\",\"score\":null,\"itemUuid\":null},{\"prefix\":\"C\",\"content\":\"<span style=\\\"color: rgba(0, 0, 0, 0.85); font-family: Inter, -apple-system, BlinkMacSystemFont, &quot;Segoe UI&quot;, &quot;PingFang SC&quot;, &quot;Hiragino Sans GB&quot;, &quot;Microsoft YaHei&quot;, &quot;Helvetica Neue&quot;, Helvetica, Arial, sans-serif; background-color: #FFFFFF;\\\">我国根本政治制度的正式确立</span>\",\"score\":null,\"itemUuid\":null},{\"prefix\":\"D\",\"content\":\"<span style=\\\"color: rgba(0, 0, 0, 0.85); font-family: Inter, -apple-system, BlinkMacSystemFont, &quot;Segoe UI&quot;, &quot;PingFang SC&quot;, &quot;Hiragino Sans GB&quot;, &quot;Microsoft YaHei&quot;, &quot;Helvetica Neue&quot;, Helvetica, Arial, sans-serif; background-color: #FFFFFF;\\\">社会主义市场经济体制的初步建立</span>\",\"score\":null,\"itemUuid\":null}],\"correct\":\"C\"}', '2025-12-12 16:37:17');
INSERT INTO `t_text_content` VALUES (2, '[{"name":"期末测试标题1","questionItems":[{"id":1,"itemOrder":1},{"id":2,"itemOrder":2}]}]', '2025-12-12 16:38:07');
INSERT INTO `t_text_content` VALUES (3, '{\"titleContent\":\"文艺复兴时期，某学者提出 “人是万物的尺度” 并非对古希腊智者学派观点的简单复刻，而是赋予其新的内涵。这一 “新内涵” 强调的核心是（）\",\"analyze\":\"<ul class=\\\"auto-hide-last-sibling-br\\\" style=\\\"outline: none; -webkit-font-smoothing: antialiased; box-sizing: border-box; -webkit-tap-highlight-color: rgba(0, 0, 0, 0); border: 0px solid; margin-top: var(--md-box-ul-margin-top); margin-right: var(--md-box-ul-margin-right); margin-bottom: var(--md-box-ul-margin-bottom); margin-left: var(--md-box-ul-margin-left); padding-top: var(--md-box-ul-padding-top); padding-right: var(--md-box-ul-padding-right); padding-bottom: var(--md-box-ul-padding-bottom); padding-left: var(--md-box-ul-padding-left); list-style: none; overflow-anchor: auto; font-family: Inter, -apple-system, BlinkMacSystemFont, &quot;Segoe UI&quot;, &quot;PingFang SC&quot;, &quot;Hiragino Sans GB&quot;, &quot;Microsoft YaHei&quot;, &quot;Helvetica Neue&quot;, Helvetica, Arial, sans-serif; white-space: normal; background-color: rgb(255, 255, 255);\\\"><li><span style=\\\"outline: none; -webkit-font-smoothing: antialiased; box-sizing: border-box; -webkit-tap-highlight-color: ; border: 0px solid; margin: 0px; padding: 0px; font-weight: var(--md-box-body-strong-font-weight); color: var(--md-box-samantha-deep-text-color) !important; font-size: var(--md-box-samantha-normal-text-font-size); line-height: var(--md-box-samantha-normal-text-line-height); overflow-anchor: auto;\\\">A 选项错误</span>：反对封建专制是启蒙运动的核心主张，文艺复兴尚未明确提出这一目标，其主要矛头是宗教神学对人性的束缚。</li><li><span style=\\\"outline: none; -webkit-font-smoothing: antialiased; box-sizing: border-box; -webkit-tap-highlight-color: ; border: 0px solid; margin: 0px; padding: 0px; font-weight: var(--md-box-body-strong-font-weight); color: var(--md-box-samantha-deep-text-color) !important; font-size: var(--md-box-samantha-normal-text-font-size); line-height: var(--md-box-samantha-normal-text-line-height); overflow-anchor: auto;\\\">B 选项正确</span>：古希腊智者学派的 “人是万物的尺度” 强调人的主观感受，而文艺复兴时期的学者在此基础上，结合人文主义精神，突出人的价值与尊严，倡导个性解放，反对宗教神学的禁欲主义。</li><li><span style=\\\"outline: none; -webkit-font-smoothing: antialiased; box-sizing: border-box; -webkit-tap-highlight-color: ; border: 0px solid; margin: 0px; padding: 0px; font-weight: var(--md-box-body-strong-font-weight); color: var(--md-box-samantha-deep-text-color) !important; font-size: var(--md-box-samantha-normal-text-font-size); line-height: var(--md-box-samantha-normal-text-line-height); overflow-anchor: auto;\\\">C 选项错误</span>：依靠理性是启蒙运动的标志，文艺复兴更强调人性的解放，而非理性的主导。</li><li><span style=\\\"outline: none; -webkit-font-smoothing: antialiased; box-sizing: border-box; -webkit-tap-highlight-color: ; border: 0px solid; margin: 0px; padding: 0px; font-weight: var(--md-box-body-strong-font-weight); color: var(--md-box-samantha-deep-text-color) !important; font-size: var(--md-box-samantha-normal-text-font-size); line-height: var(--md-box-samantha-normal-text-line-height); overflow-anchor: auto;\\\">D 选项错误</span>：推动民族国家独立与民族意识觉醒是宗教改革的影响之一，与文艺复兴的核心内涵无关。</li></ul>\",\"questionItemObjects\":[{\"prefix\":\"A\",\"content\":\"<span style=\\\"color: rgba(0, 0, 0, 0.85); font-family: Inter, -apple-system, BlinkMacSystemFont, &quot;Segoe UI&quot;, &quot;PingFang SC&quot;, &quot;Hiragino Sans GB&quot;, &quot;Microsoft YaHei&quot;, &quot;Helvetica Neue&quot;, Helvetica, Arial, sans-serif; background-color: #FFFFFF;\\\">反对封建专制与宗教神学的压迫</span>\",\"score\":null,\"itemUuid\":null},{\"prefix\":\"B\",\"content\":\"突出人的价值与尊严，倡导个性解放\",\"score\":null,\"itemUuid\":null},{\"prefix\":\"C\",\"content\":\"<span style=\\\"color: rgba(0, 0, 0, 0.85); font-family: Inter, -apple-system, BlinkMacSystemFont, &quot;Segoe UI&quot;, &quot;PingFang SC&quot;, &quot;Hiragino Sans GB&quot;, &quot;Microsoft YaHei&quot;, &quot;Helvetica Neue&quot;, Helvetica, Arial, sans-serif; background-color: #FFFFFF;\\\">主张依靠理性，远离重蹈古希腊的覆辙</span>\",\"score\":null,\"itemUuid\":null},{\"prefix\":\"D\",\"content\":\"<span style=\\\"color: rgba(0, 0, 0, 0.85); font-family: Inter, -apple-system, BlinkMacSystemFont, &quot;Segoe UI&quot;, &quot;PingFang SC&quot;, &quot;Hiragino Sans GB&quot;, &quot;Microsoft YaHei&quot;, &quot;Helvetica Neue&quot;, Helvetica, Arial, sans-serif; background-color: #FFFFFF;\\\">推动多民族国家独立与民族意识觉醒</span>\",\"score\":null,\"itemUuid\":null}],\"correct\":\"B\"}', '2025-12-12 16:55:23');
INSERT INTO `t_text_content` VALUES (4, '[{\"name\":\"期中测试标题1\",\"questionItems\":[{\"id\":2,\"itemOrder\":1},{\"id\":1,\"itemOrder\":2}]}]', '2025-12-12 17:00:28');
INSERT INTO `t_text_content` VALUES (5, '[{"examPaperId":1,"examPaperName":"期末测试","itemOrder":null}]', '2025-12-12 17:02:54');
INSERT INTO `t_text_content` VALUES (25, '[{"name":"数学单元测试标题","questionItems":[{"id":1,"itemOrder":1},{"id":2,"itemOrder":2}]}]', '2025-12-01 08:00:00');
INSERT INTO `t_text_content` VALUES (26, '[{"name":"语文阅读理解标题","questionItems":[{"id":1,"itemOrder":1},{"id":2,"itemOrder":2}]}]', '2025-12-02 09:00:00');
INSERT INTO `t_text_content` VALUES (27, '[{"name":"英语听力测试标题","questionItems":[{"id":1,"itemOrder":1},{"id":2,"itemOrder":2}]}]', '2025-12-03 10:00:00');
INSERT INTO `t_text_content` VALUES (28, '[{"name":"物理实验考核标题","questionItems":[{"id":1,"itemOrder":1},{"id":2,"itemOrder":2}]}]', '2025-12-04 14:00:00');
INSERT INTO `t_text_content` VALUES (29, '[{"name":"化学综合评价标题","questionItems":[{"id":1,"itemOrder":1},{"id":2,"itemOrder":2}]}]', '2025-12-05 08:30:00');
INSERT INTO `t_text_content` VALUES (30, '[{"name":"生物知识竞赛标题","questionItems":[{"id":1,"itemOrder":1},{"id":2,"itemOrder":2}]}]', '2025-12-06 09:00:00');
INSERT INTO `t_text_content` VALUES (31, '[{"name":"政治时事分析标题","questionItems":[{"id":1,"itemOrder":1},{"id":2,"itemOrder":2}]}]', '2025-12-07 10:00:00');
INSERT INTO `t_text_content` VALUES (32, '[{"name":"地理综合测试标题","questionItems":[{"id":1,"itemOrder":1},{"id":2,"itemOrder":2}]}]', '2025-12-08 11:00:00');
INSERT INTO `t_text_content` VALUES (33, '[{"name":"高二数学月考标题","questionItems":[{"id":1,"itemOrder":1},{"id":2,"itemOrder":2}]}]', '2025-12-09 08:00:00');
INSERT INTO `t_text_content` VALUES (34, '[{"name":"高一历史周测标题","questionItems":[{"id":1,"itemOrder":1},{"id":2,"itemOrder":2}]}]', '2025-12-10 09:00:00');
INSERT INTO `t_text_content` VALUES (35, '[{"examPaperId":6,"examPaperName":"物理实验考核","itemOrder":null}]', '2025-12-04 14:00:00');
INSERT INTO `t_text_content` VALUES (36, '[{"examPaperId":8,"examPaperName":"生物知识竞赛","itemOrder":null}]', '2025-12-06 09:00:00');
INSERT INTO `t_text_content` VALUES (37, '[{"examPaperId":6,"examPaperAnswerId":9,"status":2}]', '2025-12-04 15:30:00');
INSERT INTO `t_text_content` VALUES (38, '[{"examPaperId":6,"examPaperAnswerId":10,"status":2}]', '2025-12-04 16:00:00');
INSERT INTO `t_text_content` VALUES (39, '[{"examPaperId":8,"examPaperAnswerId":12,"status":2}]', '2025-12-06 11:00:00');
INSERT INTO `t_text_content` VALUES (6, '[{\"examPaperId\":1,\"examPaperAnswerId\":1,\"status\":2}]', '2025-12-12 17:04:54');

-- ----------------------------
-- Table structure for t_user
-- ----------------------------
DROP TABLE IF EXISTS `t_user`;
CREATE TABLE `t_user`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_uuid` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `user_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `real_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `age` int(11) NULL DEFAULT NULL,
  `sex` int(11) NULL DEFAULT NULL,
  `birth_day` datetime NULL DEFAULT NULL,
  `user_level` int(11) NULL DEFAULT NULL,
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `role` int(11) NULL DEFAULT NULL,
  `status` int(11) NULL DEFAULT NULL,
  `image_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `create_time` datetime NULL DEFAULT NULL,
  `modify_time` datetime NULL DEFAULT NULL,
  `last_active_time` datetime NULL DEFAULT NULL,
  `deleted` bit(1) NULL DEFAULT NULL,
  `wx_open_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 18 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of t_user
-- ----------------------------
INSERT INTO `t_user` VALUES (1, 'd2d29da2-dcb3-4013-b874-727626236f47', 'student', 'D1AGFL+Gx37t0NPG4d6biYP5Z31cNbwhK5w1lUeiHB2zagqbk8efYfSjYoh1Z/j1dkiRjHU+b0EpwzCh8IGsksJjzD65ci5LsnodQVf4Uj6D3pwoscXGqmkjjpzvSJbx42swwNTA+QoDU8YLo7JhtbUK2X0qCjFGpd+8eJ5BGvk=', '学生', 18, 1, '2019-09-01 00:00:00', 12, '19171171610', 1, 1, 'https://www.mindskip.net:9008/image/ba607a75-83ba-4530-8e23-660b72dc4953/头像.jpg', '2019-09-07 18:55:02', '2025-12-12 17:04:36', NULL, b'0', NULL);
INSERT INTO `t_user` VALUES (2, '52045f5f-a13f-4ccc-93dd-f7ee8270ad4c', 'admin', 'D1AGFL+Gx37t0NPG4d6biYP5Z31cNbwhK5w1lUeiHB2zagqbk8efYfSjYoh1Z/j1dkiRjHU+b0EpwzCh8IGsksJjzD65ci5LsnodQVf4Uj6D3pwoscXGqmkjjpzvSJbx42swwNTA+QoDU8YLo7JhtbUK2X0qCjFGpd+8eJ5BGvk=', '管理员', 30, 1, '2019-09-07 18:56:07', NULL, NULL, 3, 1, NULL, '2019-09-07 18:56:21', NULL, NULL, b'0', NULL);
INSERT INTO `t_user` VALUES (3, 'ce0dcc2c-e1df-4218-8161-61b70b29e2bf', '学生2', 'DjQjpe8sLrU/O5gGsNh5sJ6/SAW32fD0rTAN9YaaymvJmGOHNHZOdOhnApZ+Hu7v5bZOoeVe+/AkM09mhFDsjU6OpJmUuHfTNsYdN2U7cjvItWC5HKLCpz+C2ClMIGaWyf/x++w4iNnUgBsLuFXtj9IMoy1GvePtXEVOjyP3fDk=', '黄夏温', 21, 2, '2001-02-06 00:00:00', 12, '14536789240', 1, 1, NULL, '2025-12-12 16:33:55', NULL, '2025-12-12 16:33:55', b'0', NULL);
INSERT INTO `t_user` VALUES (4, '9a505ae1-a746-4065-b8ad-048c0b277216', 'admin2', 'nZLeS4V+Kr7rG6J5mj6L6x+l3IpTr6jYVAhWz6o0PT/+bH4LApcPLrF+2TUGGZjPniv1QACuefp9LUvB8taF5QPH6F5uAAWnwp00elZJif72L0YwcXXmdX8ElY46GypdAEqmX/wnS5TWVXiTb/InnghLWkorMVeKAn/sFp/5U7Y=', '黄小冰', 21, 1, '2020-02-04 00:00:00', NULL, '13542674589', 3, 1, NULL, '2025-12-12 16:34:49', NULL, '2025-12-12 16:34:49', b'0', NULL);
INSERT INTO `t_user` VALUES (5, 'a1b2c3d4-e5f6-4789-a1b2-c3d4e5f6a7b8', 'student3', 'D1AGFL+Gx37t0NPG4d6biYP5Z31cNbwhK5w1lUeiHB2zagqbk8efYfSjYoh1Z/j1dkiRjHU+b0EpwzCh8IGsksJjzD65ci5LsnodQVf4Uj6D3pwoscXGqmkjjpzvSJbx42swwNTA+QoDU8YLo7JhtbUK2X0qCjFGpd+8eJ5BGvk=', '李明', 17, 1, '2006-03-15 00:00:00', 11, '13812345678', 1, 1, NULL, '2025-11-01 10:20:30', NULL, NULL, b'0', NULL);
INSERT INTO `t_user` VALUES (6, 'b2c3d4e5-f6a7-4890-b2c3-d4e5f6a7b8c9', 'student4', 'D1AGFL+Gx37t0NPG4d6biYP5Z31cNbwhK5w1lUeiHB2zagqbk8efYfSjYoh1Z/j1dkiRjHU+b0EpwzCh8IGsksJjzD65ci5LsnodQVf4Uj6D3pwoscXGqmkjjpzvSJbx42swwNTA+QoDU8YLo7JhtbUK2X0qCjFGpd+8eJ5BGvk=', '王芳', 16, 2, '2007-06-20 00:00:00', 10, '13998765432', 1, 1, NULL, '2025-11-02 14:15:20', NULL, NULL, b'0', NULL);
INSERT INTO `t_user` VALUES (7, 'c3d4e5f6-a7b8-4901-c3d4-e5f6a7b8c9d0', 'student5', 'D1AGFL+Gx37t0NPG4d6biYP5Z31cNbwhK5w1lUeiHB2zagqbk8efYfSjYoh1Z/j1dkiRjHU+b0EpwzCh8IGsksJjzD65ci5LsnodQVf4Uj6D3pwoscXGqmkjjpzvSJbx42swwNTA+QoDU8YLo7JhtbUK2X0qCjFGpd+8eJ5BGvk=', '张伟', 18, 1, '2005-08-10 00:00:00', 12, '13711223344', 1, 1, NULL, '2025-11-03 09:30:15', NULL, NULL, b'0', NULL);
INSERT INTO `t_user` VALUES (8, 'd4e5f6a7-b8c9-4012-d4e5-f6a7b8c9d0e1', 'student6', 'D1AGFL+Gx37t0NPG4d6biYP5Z31cNbwhK5w1lUeiHB2zagqbk8efYfSjYoh1Z/j1dkiRjHU+b0EpwzCh8IGsksJjzD65ci5LsnodQVf4Uj6D3pwoscXGqmkjjpzvSJbx42swwNTA+QoDU8YLo7JhtbUK2X0qCjFGpd+8eJ5BGvk=', '刘丽', 17, 2, '2006-01-25 00:00:00', 11, '13655667788', 1, 1, NULL, '2025-11-04 16:45:50', NULL, NULL, b'0', NULL);
INSERT INTO `t_user` VALUES (9, 'e5f6a7b8-c9d0-4123-e5f6-a7b8c9d0e1f2', 'student7', 'D1AGFL+Gx37t0NPG4d6biYP5Z31cNbwhK5w1lUeiHB2zagqbk8efYfSjYoh1Z/j1dkiRjHU+b0EpwzCh8IGsksJjzD65ci5LsnodQVf4Uj6D3pwoscXGqmkjjpzvSJbx42swwNTA+QoDU8YLo7JhtbUK2X0qCjFGpd+8eJ5BGvk=', '陈明', 18, 1, '2005-11-08 00:00:00', 12, '13544556677', 1, 1, NULL, '2025-11-05 11:20:40', NULL, NULL, b'0', NULL);
INSERT INTO `t_user` VALUES (10, 'f6a7b8c9-d0e1-4234-f6a7-b8c9d0e1f2a3', 'student8', 'D1AGFL+Gx37t0NPG4d6biYP5Z31cNbwhK5w1lUeiHB2zagqbk8efYfSjYoh1Z/j1dkiRjHU+b0EpwzCh8IGsksJjzD65ci5LsnodQVf4Uj6D3pwoscXGqmkjjpzvSJbx42swwNTA+QoDU8YLo7JhtbUK2X0qCjFGpd+8eJ5BGvk=', '赵芳', 16, 2, '2007-04-12 00:00:00', 10, '13433445566', 1, 1, NULL, '2025-11-06 13:55:25', NULL, NULL, b'0', NULL);
INSERT INTO `t_user` VALUES (11, 'a7b8c9d0-e1f2-4345-a7b8-c9d0e1f2a3b4', 'student9', 'D1AGFL+Gx37t0NPG4d6biYP5Z31cNbwhK5w1lUeiHB2zagqbk8efYfSjYoh1Z/j1dkiRjHU+b0EpwzCh8IGsksJjzD65ci5LsnodQVf4Uj6D3pwoscXGqmkjjpzvSJbx42swwNTA+QoDU8YLo7JhtbUK2X0qCjFGpd+8eJ5BGvk=', '周强', 17, 1, '2006-07-18 00:00:00', 11, '13322334455', 1, 1, NULL, '2025-11-07 15:10:35', NULL, NULL, b'0', NULL);
INSERT INTO `t_user` VALUES (12, 'b8c9d0e1-f2a3-4456-b8c9-d0e1f2a3b4c5', 'student10', 'D1AGFL+Gx37t0NPG4d6biYP5Z31cNbwhK5w1lUeiHB2zagqbk8efYfSjYoh1Z/j1dkiRjHU+b0EpwzCh8IGsksJjzD65ci5LsnodQVf4Uj6D3pwoscXGqmkjjpzvSJbx42swwNTA+QoDU8YLo7JhtbUK2X0qCjFGpd+8eJ5BGvk=', '吴佳', 18, 2, '2005-09-30 00:00:00', 12, '13211223344', 1, 1, NULL, '2025-11-08 08:40:20', NULL, NULL, b'0', NULL);
INSERT INTO `t_user` VALUES (13, 'c9d0e1f2-a3b4-4567-c9d0-e1f2a3b4c5d6', 'teacher1', 'D1AGFL+Gx37t0NPG4d6biYP5Z31cNbwhK5w1lUeiHB2zagqbk8efYfSjYoh1Z/j1dkiRjHU+b0EpwzCh8IGsksJjzD65ci5LsnodQVf4Uj6D3pwoscXGqmkjjpzvSJbx42swwNTA+QoDU8YLo7JhtbUK2X0qCjFGpd+8eJ5BGvk=', '王老师', 35, 1, '1988-05-12 00:00:00', NULL, '13100112233', 2, 1, NULL, '2025-10-01 09:00:00', NULL, NULL, b'0', NULL);
INSERT INTO `t_user` VALUES (14, 'd0e1f2a3-b4c5-4678-d0e1-f2a3b4c5d6e7', 'teacher2', 'D1AGFL+Gx37t0NPG4d6biYP5Z31cNbwhK5w1lUeiHB2zagqbk8efYfSjYoh1Z/j1dkiRjHU+b0EpwzCh8IGsksJjzD65ci5LsnodQVf4Uj6D3pwoscXGqmkjjpzvSJbx42swwNTA+QoDU8YLo7JhtbUK2X0qCjFGpd+8eJ5BGvk=', '李老师', 32, 2, '1991-08-20 00:00:00', NULL, '13099887766', 2, 1, NULL, '2025-10-02 10:30:00', NULL, NULL, b'0', NULL);
INSERT INTO `t_user` VALUES (15, 'e1f2a3b4-c5d6-4789-e1f2-a3b4c5d6e7f8', 'teacher3', 'D1AGFL+Gx37t0NPG4d6biYP5Z31cNbwhK5w1lUeiHB2zagqbk8efYfSjYoh1Z/j1dkiRjHU+b0EpwzCh8IGsksJjzD65ci5LsnodQVf4Uj6D3pwoscXGqmkjjpzvSJbx42swwNTA+QoDU8YLo7JhtbUK2X0qCjFGpd+8eJ5BGvk=', '张老师', 28, 1, '1995-03-15 00:00:00', NULL, '13088776655', 2, 1, NULL, '2025-10-03 11:00:00', NULL, NULL, b'0', NULL);
INSERT INTO `t_user` VALUES (16, 'f2a3b4c5-d6e7-4890-f2a3-b4c5d6e7f8a9', 'teacher4', 'D1AGFL+Gx37t0NPG4d6biYP5Z31cNbwhK5w1lUeiHB2zagqbk8efYfSjYoh1Z/j1dkiRjHU+b0EpwzCh8IGsksJjzD65ci5LsnodQVf4Uj6D3pwoscXGqmkjjpzvSJbx42swwNTA+QoDU8YLo7JhtbUK2X0qCjFGpd+8eJ5BGvk=', '陈老师', 40, 2, '1983-12-10 00:00:00', NULL, '13077665544', 2, 1, NULL, '2025-10-04 14:20:00', NULL, NULL, b'0', NULL);
INSERT INTO `t_user` VALUES (17, 'a3b4c5d6-e7f8-4901-a3b4-c5d6e7f8a9b0', 'teacher5', 'D1AGFL+Gx37t0NPG4d6biYP5Z31cNbwhK5w1lUeiHB2zagqbk8efYfSjYoh1Z/j1dkiRjHU+b0EpwzCh8IGsksJjzD65ci5LsnodQVf4Uj6D3pwoscXGqmkjjpzvSJbx42swwNTA+QoDU8YLo7JhtbUK2X0qCjFGpd+8eJ5BGvk=', '赵老师', 38, 1, '1985-06-25 00:00:00', NULL, '13066554433', 2, 1, NULL, '2025-10-05 08:30:00', NULL, NULL, b'0', NULL);

-- ----------------------------
-- Table structure for t_user_event_log
-- ----------------------------
DROP TABLE IF EXISTS `t_user_event_log`;
CREATE TABLE `t_user_event_log`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NULL DEFAULT NULL,
  `user_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `real_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `create_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 41 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of t_user_event_log
-- ----------------------------
INSERT INTO `t_user_event_log` VALUES (1, 2, 'admin', '管理员', 'admin 登录了学之思开源考试系统', '2025-12-12 16:25:41');
INSERT INTO `t_user_event_log` VALUES (2, 1, 'student', '学生', 'student 登录了学之思开源考试系统', '2025-12-12 16:39:10');
INSERT INTO `t_user_event_log` VALUES (3, 2, 'admin', '管理员', 'admin 登录了学之思开源考试系统', '2025-12-12 16:39:45');
INSERT INTO `t_user_event_log` VALUES (4, 1, 'student', '学生', 'student 登录了学之思开源考试系统', '2025-12-12 17:03:45');
INSERT INTO `t_user_event_log` VALUES (5, 2, 'admin', '管理员', 'admin 登录了学之思开源考试系统', '2025-12-12 17:04:00');
INSERT INTO `t_user_event_log` VALUES (6, 1, 'student', '学生', 'student 登录了学之思开源考试系统', '2025-12-12 17:04:38');
INSERT INTO `t_user_event_log` VALUES (7, 1, 'student', '学生', 'student 提交试卷：期末测试 得分：0 耗时：3 秒', '2025-12-12 17:04:54');
INSERT INTO `t_user_event_log` VALUES (8, 1, 'student', '学生', 'student 提交试卷：期中测试 得分：20 耗时：5 秒', '2025-12-12 17:05:06');
INSERT INTO `t_user_event_log` VALUES (9, 2, 'admin', '管理员', 'admin 登录了学之思开源考试系统', '2025-12-12 17:05:18');
INSERT INTO `t_user_event_log` VALUES (10, 1, 'student', '学生', 'student 登录了学之思开源考试系统', '2025-12-01 09:00:00');
INSERT INTO `t_user_event_log` VALUES (11, 1, 'student', '学生', 'student 提交试卷：数学单元测试 得分：120 耗时：50 分钟', '2025-12-01 10:30:00');
INSERT INTO `t_user_event_log` VALUES (12, 1, 'student', '学生', 'student 登录了学之思开源考试系统', '2025-12-01 10:00:00');
INSERT INTO `t_user_event_log` VALUES (13, 1, 'student', '学生', 'student 提交试卷：数学单元测试 得分：135 耗时：55 分钟', '2025-12-01 11:15:00');
INSERT INTO `t_user_event_log` VALUES (14, 1, 'student', '学生', 'student 登录了学之思开源考试系统', '2025-12-02 09:30:00');
INSERT INTO `t_user_event_log` VALUES (15, 1, 'student', '学生', 'student 提交试卷：语文阅读理解 得分：95 耗时：80 分钟', '2025-12-02 10:30:00');
INSERT INTO `t_user_event_log` VALUES (16, 1, 'student', '学生', 'student 登录了学之思开源考试系统', '2025-12-02 10:30:00');
INSERT INTO `t_user_event_log` VALUES (17, 1, 'student', '学生', 'student 提交试卷：语文阅读理解 得分：108 耗时：85 分钟', '2025-12-02 11:20:00');
INSERT INTO `t_user_event_log` VALUES (18, 1, 'student', '学生', 'student 登录了学之思开源考试系统', '2025-12-03 10:15:00');
INSERT INTO `t_user_event_log` VALUES (19, 1, 'student', '学生', 'student 提交试卷：英语听力测试 得分：85 耗时：40 分钟', '2025-12-03 11:00:00');
INSERT INTO `t_user_event_log` VALUES (20, 1, 'student', '学生', 'student 登录了学之思开源考试系统', '2025-12-03 11:00:00');
INSERT INTO `t_user_event_log` VALUES (21, 1, 'student', '学生', 'student 提交试卷：英语听力测试 得分：92 耗时：42 分钟', '2025-12-03 11:45:00');
INSERT INTO `t_user_event_log` VALUES (22, 13, 'teacher1', '王老师', 'teacher1 登录了学之思开源考试系统', '2025-12-04 08:00:00');
INSERT INTO `t_user_event_log` VALUES (23, 1, 'student', '学生', 'student 登录了学之思开源考试系统', '2025-12-04 14:30:00');
INSERT INTO `t_user_event_log` VALUES (24, 1, 'student', '学生', 'student 提交试卷：物理实验考核 得分：130 耗时：85 分钟', '2025-12-04 15:30:00');
INSERT INTO `t_user_event_log` VALUES (25, 1, 'student', '学生', 'student 登录了学之思开源考试系统', '2025-12-04 15:00:00');
INSERT INTO `t_user_event_log` VALUES (26, 1, 'student', '学生', 'student 提交试卷：物理实验考核 得分：142 耗时：88 分钟', '2025-12-04 16:00:00');
INSERT INTO `t_user_event_log` VALUES (27, 14, 'teacher2', '李老师', 'teacher2 登录了学之思开源考试系统', '2025-12-05 08:00:00');
INSERT INTO `t_user_event_log` VALUES (28, 1, 'student', '学生', 'student 登录了学之思开源考试系统', '2025-12-05 09:00:00');
INSERT INTO `t_user_event_log` VALUES (29, 1, 'student', '学生', 'student 提交试卷：化学综合评价 得分：110 耗时：70 分钟', '2025-12-05 10:00:00');
INSERT INTO `t_user_event_log` VALUES (30, 1, 'student', '学生', 'student 登录了学之思开源考试系统', '2025-12-06 10:00:00');
INSERT INTO `t_user_event_log` VALUES (31, 1, 'student', '学生', 'student 提交试卷：生物知识竞赛 得分：175 耗时：115 分钟', '2025-12-06 11:00:00');
INSERT INTO `t_user_event_log` VALUES (32, 1, 'student', '学生', 'student 登录了学之思开源考试系统', '2025-12-07 10:30:00');
INSERT INTO `t_user_event_log` VALUES (33, 1, 'student', '学生', 'student 提交试卷：政治时事分析 得分：88 耗时：55 分钟', '2025-12-07 11:30:00');
INSERT INTO `t_user_event_log` VALUES (34, 1, 'student', '学生', 'student 登录了学之思开源考试系统', '2025-12-08 11:30:00');
INSERT INTO `t_user_event_log` VALUES (35, 1, 'student', '学生', 'student 提交试卷：地理综合测试 得分：98 耗时：65 分钟', '2025-12-08 12:30:00');
INSERT INTO `t_user_event_log` VALUES (36, 1, 'student', '学生', 'student 登录了学之思开源考试系统', '2025-12-09 09:00:00');
INSERT INTO `t_user_event_log` VALUES (37, 1, 'student', '学生', 'student 提交试卷：高二数学月考 得分：138 耗时：87 分钟', '2025-12-09 10:00:00');
INSERT INTO `t_user_event_log` VALUES (38, 1, 'student', '学生', 'student 登录了学之思开源考试系统', '2025-12-10 09:30:00');
INSERT INTO `t_user_event_log` VALUES (39, 1, 'student', '学生', 'student 提交试卷：高一历史周测 得分：85 耗时：48 分钟', '2025-12-10 10:30:00');
INSERT INTO `t_user_event_log` VALUES (40, 15, 'teacher3', '张老师', 'teacher3 登录了学之思开源考试系统', '2025-12-11 08:00:00');

-- ----------------------------
-- Table structure for t_user_token
-- ----------------------------
DROP TABLE IF EXISTS `t_user_token`;
CREATE TABLE `t_user_token`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `token` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `user_id` int(11) NULL DEFAULT NULL,
  `wx_open_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `create_time` datetime NULL DEFAULT NULL,
  `end_time` datetime NULL DEFAULT NULL,
  `user_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of t_user_token
-- ----------------------------

SET FOREIGN_KEY_CHECKS = 1;
