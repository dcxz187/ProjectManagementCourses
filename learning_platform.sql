/*
 Navicat Premium Data Transfer

 Source Server         : gf
 Source Server Type    : MySQL
 Source Server Version : 80040 (8.0.40)
 Source Host           : localhost:3306
 Source Schema         : learning_platform

 Target Server Type    : MySQL
 Target Server Version : 80040 (8.0.40)
 File Encoding         : 65001

 Date: 02/01/2026 14:46:02
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for assignments
-- ----------------------------
DROP TABLE IF EXISTS `assignments`;
CREATE TABLE `assignments`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `course_id` bigint NOT NULL COMMENT '课程ID',
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '作业标题',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '作业描述',
  `deadline` datetime NULL DEFAULT NULL COMMENT '截止时间',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_course_id`(`course_id` ASC) USING BTREE,
  CONSTRAINT `fk_assignments_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '作业表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of assignments
-- ----------------------------
INSERT INTO `assignments` VALUES (1, 1, 'Spring Boot 项目实践', '完成一个基于Spring Boot的RESTful API项目，要求包含用户管理、数据CRUD等功能。', '2026-01-09 14:17:32', '2026-01-02 14:17:32');
INSERT INTO `assignments` VALUES (2, 1, 'Spring Data JPA 练习', '使用Spring Data JPA实现复杂查询，包括分页、排序、条件查询等。', '2026-01-07 14:17:32', '2026-01-02 14:17:32');
INSERT INTO `assignments` VALUES (3, 2, 'Vue 组件开发', '开发一个完整的Vue组件，要求包含数据绑定、事件处理、样式等。', '2026-01-12 14:17:32', '2026-01-02 14:17:32');
INSERT INTO `assignments` VALUES (4, 2, 'Vue Router 路由配置', '配置Vue Router，实现多页面路由跳转和参数传递。', '2026-01-10 14:17:32', '2026-01-02 14:17:32');

-- ----------------------------
-- Table structure for chapters
-- ----------------------------
DROP TABLE IF EXISTS `chapters`;
CREATE TABLE `chapters`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `course_id` bigint NOT NULL COMMENT '课程ID',
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '章节标题',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '章节内容',
  `video_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '视频链接',
  `document_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '文档链接',
  `order_index` int NULL DEFAULT 0 COMMENT '顺序',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_course_id`(`course_id` ASC) USING BTREE,
  INDEX `idx_order_index`(`course_id` ASC, `order_index` ASC) USING BTREE,
  CONSTRAINT `fk_chapters_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '章节表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of chapters
-- ----------------------------
INSERT INTO `chapters` VALUES (1, 1, '第一章：Spring Boot 入门', '介绍Spring Boot的基本概念、优势和应用场景。', NULL, 'documents/9c502f17-910e-4821-a0c3-03d99571d8f8.txt', 1, '2026-01-02 14:17:32');
INSERT INTO `chapters` VALUES (2, 1, '第二章：项目搭建', '学习如何快速搭建Spring Boot项目，配置开发环境。', NULL, NULL, 2, '2026-01-02 14:17:32');
INSERT INTO `chapters` VALUES (3, 1, '第三章：核心注解', '深入理解Spring Boot的核心注解及其使用方法。', NULL, NULL, 3, '2026-01-02 14:17:32');
INSERT INTO `chapters` VALUES (4, 1, '第四章：数据访问', '学习Spring Data JPA的使用，实现数据库操作。', NULL, NULL, 4, '2026-01-02 14:17:32');
INSERT INTO `chapters` VALUES (5, 1, '第五章：RESTful API', '掌握RESTful API的设计和实现，学习前后端分离开发。', NULL, NULL, 5, '2026-01-02 14:17:32');
INSERT INTO `chapters` VALUES (6, 2, '第一章：Vue.js 简介', '了解Vue.js框架的特点、优势和发展历程。', NULL, NULL, 1, '2026-01-02 14:17:32');
INSERT INTO `chapters` VALUES (7, 2, '第二章：Vue 基础语法', '学习Vue的基本语法，包括模板、指令、计算属性等。', NULL, NULL, 2, '2026-01-02 14:17:32');
INSERT INTO `chapters` VALUES (8, 2, '第三章：组件开发', '深入学习Vue组件化开发，包括组件通信、插槽等。', NULL, NULL, 3, '2026-01-02 14:17:32');
INSERT INTO `chapters` VALUES (9, 2, '第四章：Vue Router', '学习Vue Router的使用，实现单页应用路由管理。', NULL, NULL, 4, '2026-01-02 14:17:32');
INSERT INTO `chapters` VALUES (10, 2, '第五章：Vuex 状态管理', '掌握Vuex状态管理，实现复杂应用的状态管理。', NULL, NULL, 5, '2026-01-02 14:17:32');
INSERT INTO `chapters` VALUES (11, 3, '第一章：MySQL 基础', 'MySQL数据库基础知识，包括数据类型、表结构设计等。', NULL, NULL, 1, '2026-01-02 14:17:32');
INSERT INTO `chapters` VALUES (12, 3, '第二章：SQL 查询优化', '学习SQL查询语句的优化技巧，提高查询性能。', NULL, NULL, 2, '2026-01-02 14:17:32');
INSERT INTO `chapters` VALUES (13, 3, '第三章：索引优化', '深入理解MySQL索引原理，学习索引设计和优化。', NULL, NULL, 3, '2026-01-02 14:17:32');
INSERT INTO `chapters` VALUES (14, 1, '123123', '123123', '', '', 6, '2026-01-02 14:27:54');
INSERT INTO `chapters` VALUES (15, 1, '', '', '', '', 1, '2026-01-02 14:41:22');

-- ----------------------------
-- Table structure for course_materials
-- ----------------------------
DROP TABLE IF EXISTS `course_materials`;
CREATE TABLE `course_materials`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `course_id` bigint NOT NULL COMMENT '课程ID',
  `chapter_id` bigint NULL DEFAULT NULL COMMENT '章节ID',
  `file_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '文件名',
  `file_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '文件URL',
  `file_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '文件类型：VIDEO, DOCUMENT, IMAGE等',
  `file_size` bigint NULL DEFAULT NULL COMMENT '文件大小（字节）',
  `uploader_id` bigint NULL DEFAULT NULL COMMENT '上传者ID',
  `upload_time` datetime NULL DEFAULT NULL COMMENT '上传时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_course_id`(`course_id` ASC) USING BTREE,
  INDEX `idx_chapter_id`(`chapter_id` ASC) USING BTREE,
  INDEX `idx_uploader_id`(`uploader_id` ASC) USING BTREE,
  CONSTRAINT `fk_course_materials_chapter` FOREIGN KEY (`chapter_id`) REFERENCES `chapters` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `fk_course_materials_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_course_materials_uploader` FOREIGN KEY (`uploader_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '课程资料表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of course_materials
-- ----------------------------
INSERT INTO `course_materials` VALUES (1, 1, 1, 'Spring Boot入门课件.pdf', '/materials/springboot-intro.pdf', 'DOCUMENT', 2048000, 2, '2025-12-28 14:17:32');
INSERT INTO `course_materials` VALUES (2, 1, 2, '项目搭建视频.mp4', '/materials/project-setup.mp4', 'VIDEO', 52428800, 2, '2025-12-29 14:17:32');
INSERT INTO `course_materials` VALUES (3, 2, 6, 'Vue.js基础教程.pdf', '/materials/vue-basics.pdf', 'DOCUMENT', 1536000, 2, '2025-12-30 14:17:32');
INSERT INTO `course_materials` VALUES (4, 2, 7, 'Vue语法示例代码.zip', '/materials/vue-examples.zip', 'DOCUMENT', 1024000, 2, '2025-12-31 14:17:32');

-- ----------------------------
-- Table structure for courses
-- ----------------------------
DROP TABLE IF EXISTS `courses`;
CREATE TABLE `courses`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '课程标题',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '课程描述',
  `cover_image` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '封面图片URL',
  `price` decimal(10, 2) NULL DEFAULT 0.00 COMMENT '价格',
  `teacher_id` bigint NULL DEFAULT NULL COMMENT '教师ID',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'DRAFT' COMMENT '状态：DRAFT, PUBLISHED, OFFLINE',
  `student_count` int NULL DEFAULT 0 COMMENT '学习人数',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_teacher_id`(`teacher_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  CONSTRAINT `fk_courses_teacher` FOREIGN KEY (`teacher_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '课程表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of courses
-- ----------------------------
INSERT INTO `courses` VALUES (1, 'Spring Boot 实战开发', '深入学习Spring Boot框架，从入门到精通，掌握企业级应用开发技能。', NULL, 299.00, 2, 'PUBLISHED', 4, '2026-01-02 14:17:32', '2026-01-02 14:20:11');
INSERT INTO `courses` VALUES (2, 'Vue.js 前端开发', '全面学习Vue.js框架，包括Vue 3新特性、组件化开发、状态管理等。', NULL, 199.00, 2, 'PUBLISHED', 3, '2026-01-02 14:17:32', '2026-01-02 14:26:49');
INSERT INTO `courses` VALUES (3, 'MySQL 数据库优化', '深入理解MySQL数据库原理，学习索引优化、查询优化、性能调优等高级技巧。', NULL, 249.00, 3, 'PUBLISHED', 1, '2026-01-02 14:17:32', '2026-01-02 14:17:32');
INSERT INTO `courses` VALUES (4, 'Java 基础教程', 'Java编程语言基础入门，适合零基础学员学习。', NULL, 99.00, 3, 'DRAFT', 0, '2026-01-02 14:17:32', '2026-01-02 14:17:32');

-- ----------------------------
-- Table structure for discussion_replies
-- ----------------------------
DROP TABLE IF EXISTS `discussion_replies`;
CREATE TABLE `discussion_replies`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `discussion_id` bigint NOT NULL COMMENT '讨论ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '回复内容',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_discussion_id`(`discussion_id` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  CONSTRAINT `fk_discussion_replies_discussion` FOREIGN KEY (`discussion_id`) REFERENCES `discussions` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_discussion_replies_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '讨论回复表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of discussion_replies
-- ----------------------------
INSERT INTO `discussion_replies` VALUES (1, 1, 2, '建议使用Spring Boot Starter来管理依赖，保持配置简洁。', '2025-12-29 14:17:32');
INSERT INTO `discussion_replies` VALUES (2, 1, 5, '同意，另外建议使用配置文件外部化，便于不同环境部署。', '2025-12-30 14:17:32');
INSERT INTO `discussion_replies` VALUES (3, 2, 2, '可以使用Docker容器化部署，或者打包成jar文件直接运行。', '2025-12-31 14:17:32');
INSERT INTO `discussion_replies` VALUES (4, 3, 2, 'Vue 3主要改进包括Composition API、性能提升、更好的TypeScript支持等。', '2026-01-01 14:17:32');
INSERT INTO `discussion_replies` VALUES (5, 2, 3, 'hao', '2026-01-02 14:28:41');

-- ----------------------------
-- Table structure for discussions
-- ----------------------------
DROP TABLE IF EXISTS `discussions`;
CREATE TABLE `discussions`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `course_id` bigint NOT NULL COMMENT '课程ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '讨论标题',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '讨论内容',
  `reply_count` int NULL DEFAULT 0 COMMENT '回复数',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_course_id`(`course_id` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  CONSTRAINT `fk_discussions_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_discussions_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '讨论表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of discussions
-- ----------------------------
INSERT INTO `discussions` VALUES (1, 1, 4, 'Spring Boot 最佳实践', '大家分享一下Spring Boot开发中的最佳实践和经验。', 2, '2025-12-28 14:17:32', '2025-12-29 14:17:32');
INSERT INTO `discussions` VALUES (2, 1, 5, '关于项目部署的问题', 'Spring Boot项目如何部署到生产环境？', 2, '2025-12-30 14:17:32', '2026-01-02 14:28:41');
INSERT INTO `discussions` VALUES (3, 2, 4, 'Vue 3 新特性讨论', 'Vue 3相比Vue 2有哪些重要改进？', 1, '2025-12-31 14:17:32', '2026-01-01 14:17:32');
INSERT INTO `discussions` VALUES (4, 1, 3, '??', '??', 0, '2026-01-02 14:28:53', '2026-01-02 14:28:53');

-- ----------------------------
-- Table structure for exam_answers
-- ----------------------------
DROP TABLE IF EXISTS `exam_answers`;
CREATE TABLE `exam_answers`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `exam_submission_id` bigint NOT NULL COMMENT '考试提交ID',
  `question_id` bigint NOT NULL COMMENT '题目ID',
  `answer` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '学生答案',
  `is_correct` tinyint(1) NULL DEFAULT NULL COMMENT '是否正确',
  `score` int NULL DEFAULT NULL COMMENT '该题得分',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_exam_submission_id`(`exam_submission_id` ASC) USING BTREE,
  INDEX `idx_question_id`(`question_id` ASC) USING BTREE,
  CONSTRAINT `fk_exam_answers_question` FOREIGN KEY (`question_id`) REFERENCES `exam_questions` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_exam_answers_submission` FOREIGN KEY (`exam_submission_id`) REFERENCES `exam_submissions` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 18 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '考试答案表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of exam_answers
-- ----------------------------
INSERT INTO `exam_answers` VALUES (1, 1, 1, 'A', 1, 10, '2026-01-01 14:17:32');
INSERT INTO `exam_answers` VALUES (2, 1, 2, 'C', 1, 10, '2026-01-01 14:17:32');
INSERT INTO `exam_answers` VALUES (3, 1, 3, 'D', 1, 15, '2026-01-01 14:17:32');
INSERT INTO `exam_answers` VALUES (4, 1, 4, 'D', 1, 15, '2026-01-01 14:17:32');
INSERT INTO `exam_answers` VALUES (5, 1, 5, 'D', 1, 20, '2026-01-01 14:17:32');
INSERT INTO `exam_answers` VALUES (6, 1, 6, 'D', 1, 15, '2026-01-01 14:17:32');
INSERT INTO `exam_answers` VALUES (7, 2, 1, 'A', 1, 10, '2026-01-01 14:17:32');
INSERT INTO `exam_answers` VALUES (8, 2, 2, 'B', 0, 0, '2026-01-01 14:17:32');
INSERT INTO `exam_answers` VALUES (9, 2, 3, 'A', 0, 0, '2026-01-01 14:17:32');
INSERT INTO `exam_answers` VALUES (10, 2, 4, 'D', 1, 15, '2026-01-01 14:17:32');
INSERT INTO `exam_answers` VALUES (11, 2, 5, 'D', 1, 20, '2026-01-01 14:17:32');
INSERT INTO `exam_answers` VALUES (12, 2, 6, 'C', 0, 0, '2026-01-01 14:17:32');
INSERT INTO `exam_answers` VALUES (13, 3, 6, 'D', 1, 10, '2025-12-31 14:17:32');
INSERT INTO `exam_answers` VALUES (14, 3, 7, 'D', 1, 15, '2025-12-31 14:17:32');
INSERT INTO `exam_answers` VALUES (15, 3, 8, 'D', 1, 15, '2025-12-31 14:17:32');
INSERT INTO `exam_answers` VALUES (16, 3, 9, 'D', 1, 15, '2025-12-31 14:17:32');
INSERT INTO `exam_answers` VALUES (17, 3, 10, 'B', 1, 10, '2025-12-31 14:17:32');

-- ----------------------------
-- Table structure for exam_questions
-- ----------------------------
DROP TABLE IF EXISTS `exam_questions`;
CREATE TABLE `exam_questions`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `exam_id` bigint NOT NULL COMMENT '考试ID',
  `question` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '题目',
  `option_a` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '选项A',
  `option_b` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '选项B',
  `option_c` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '选项C',
  `option_d` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '选项D',
  `correct_answer` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '正确答案：A, B, C, D',
  `score` int NULL DEFAULT NULL COMMENT '该题分值',
  `order_index` int NULL DEFAULT 0 COMMENT '顺序',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_exam_id`(`exam_id` ASC) USING BTREE,
  INDEX `idx_order_index`(`exam_id` ASC, `order_index` ASC) USING BTREE,
  CONSTRAINT `fk_exam_questions_exam` FOREIGN KEY (`exam_id`) REFERENCES `exams` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '考试题目表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of exam_questions
-- ----------------------------
INSERT INTO `exam_questions` VALUES (1, 1, 'Spring Boot的核心注解是什么？', '@SpringBootApplication', '@SpringApplication', '@BootApplication', '@Application', 'A', 10, 1, '2026-01-02 14:17:32');
INSERT INTO `exam_questions` VALUES (2, 1, 'Spring Boot默认的配置文件格式是什么？', 'XML', 'YAML', 'Properties', 'JSON', 'C', 10, 2, '2026-01-02 14:17:32');
INSERT INTO `exam_questions` VALUES (3, 1, 'Spring Data JPA中如何实现自定义查询？', '使用@Query注解', '使用命名查询', '使用Criteria API', '以上都可以', 'D', 15, 3, '2026-01-02 14:17:32');
INSERT INTO `exam_questions` VALUES (4, 1, 'Spring Boot如何实现跨域配置？', '使用@CrossOrigin注解', '配置CorsFilter', '使用WebMvcConfigurer', '以上都可以', 'D', 15, 4, '2026-01-02 14:17:32');
INSERT INTO `exam_questions` VALUES (5, 1, 'Spring Boot的自动配置原理是什么？', '基于条件注解', '基于SPI机制', '基于@EnableAutoConfiguration', '以上都是', 'D', 20, 5, '2026-01-02 14:17:32');
INSERT INTO `exam_questions` VALUES (6, 2, 'Vue.js的核心特性是什么？', '数据绑定', '组件化', '响应式系统', '以上都是', 'D', 10, 1, '2026-01-02 14:17:32');
INSERT INTO `exam_questions` VALUES (7, 2, 'Vue 3中Composition API的主要优势是什么？', '更好的逻辑复用', '更好的TypeScript支持', '更好的性能', '以上都是', 'D', 15, 2, '2026-01-02 14:17:32');
INSERT INTO `exam_questions` VALUES (8, 2, 'Vue Router中如何实现路由守卫？', '使用beforeEach', '使用beforeResolve', '使用afterEach', '以上都可以', 'D', 15, 3, '2026-01-02 14:17:32');
INSERT INTO `exam_questions` VALUES (9, 2, 'Vuex中如何修改state？', '直接修改', '通过mutations', '通过actions', 'B和C都可以', 'D', 15, 4, '2026-01-02 14:17:32');
INSERT INTO `exam_questions` VALUES (10, 2, 'Vue组件生命周期钩子中，哪个在组件挂载后调用？', 'created', 'mounted', 'updated', 'destroyed', 'B', 10, 5, '2026-01-02 14:17:32');
INSERT INTO `exam_questions` VALUES (11, 3, 'MySQL中哪种索引类型查询效率最高？', '普通索引', '唯一索引', '主键索引', '全文索引', 'C', 15, 1, '2026-01-02 14:17:32');
INSERT INTO `exam_questions` VALUES (12, 3, 'MySQL查询优化的基本原则是什么？', '使用索引', '避免全表扫描', '优化SQL语句', '以上都是', 'D', 20, 2, '2026-01-02 14:17:32');
INSERT INTO `exam_questions` VALUES (13, 3, 'MySQL中EXPLAIN命令的作用是什么？', '执行SQL语句', '分析查询计划', '优化表结构', '查看表结构', 'B', 15, 3, '2026-01-02 14:17:32');

-- ----------------------------
-- Table structure for exam_submissions
-- ----------------------------
DROP TABLE IF EXISTS `exam_submissions`;
CREATE TABLE `exam_submissions`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `exam_id` bigint NOT NULL COMMENT '考试ID',
  `student_id` bigint NOT NULL COMMENT '学生ID',
  `score` int NULL DEFAULT NULL COMMENT '得分',
  `total_score` int NULL DEFAULT NULL COMMENT '总分',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'IN_PROGRESS' COMMENT '状态：IN_PROGRESS, SUBMITTED, GRADED',
  `start_time` datetime NULL DEFAULT NULL COMMENT '开始时间',
  `submit_time` datetime NULL DEFAULT NULL COMMENT '提交时间',
  `grade_time` datetime NULL DEFAULT NULL COMMENT '批改时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_exam_id`(`exam_id` ASC) USING BTREE,
  INDEX `idx_student_id`(`student_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  CONSTRAINT `fk_exam_submissions_exam` FOREIGN KEY (`exam_id`) REFERENCES `exams` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_exam_submissions_student` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '考试提交表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of exam_submissions
-- ----------------------------
INSERT INTO `exam_submissions` VALUES (1, 1, 4, 85, 100, 'GRADED', '2026-01-01 14:17:32', '2026-01-01 14:17:32', '2026-01-01 14:17:32');
INSERT INTO `exam_submissions` VALUES (2, 1, 5, 70, 100, 'GRADED', '2026-01-01 14:17:32', '2026-01-01 14:17:32', '2026-01-01 14:17:32');
INSERT INTO `exam_submissions` VALUES (3, 2, 4, 90, 100, 'GRADED', '2025-12-31 14:17:32', '2025-12-31 14:17:32', '2025-12-31 14:17:32');

-- ----------------------------
-- Table structure for exams
-- ----------------------------
DROP TABLE IF EXISTS `exams`;
CREATE TABLE `exams`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `course_id` bigint NOT NULL COMMENT '课程ID',
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '考试标题',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '考试描述',
  `duration` int NULL DEFAULT NULL COMMENT '考试时长（分钟）',
  `total_score` int NULL DEFAULT NULL COMMENT '总分',
  `start_time` datetime NULL DEFAULT NULL COMMENT '开始时间',
  `end_time` datetime NULL DEFAULT NULL COMMENT '结束时间',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_course_id`(`course_id` ASC) USING BTREE,
  CONSTRAINT `fk_exams_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '考试表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of exams
-- ----------------------------
INSERT INTO `exams` VALUES (1, 1, 'Spring Boot 期中考试', '测试对Spring Boot核心知识的掌握程度。', 60, 100, '2026-01-03 14:17:32', '2026-01-04 14:17:32', '2026-01-02 14:17:32');
INSERT INTO `exams` VALUES (2, 2, 'Vue.js 期末考试', '全面测试Vue.js框架的掌握情况。', 90, 100, '2026-01-05 14:17:32', '2026-01-06 14:17:32', '2026-01-02 14:17:32');
INSERT INTO `exams` VALUES (3, 3, 'MySQL 优化测试', '测试MySQL数据库优化相关知识。', 45, 100, '2026-01-07 14:17:32', '2026-01-08 14:17:32', '2026-01-02 14:17:32');

-- ----------------------------
-- Table structure for notes
-- ----------------------------
DROP TABLE IF EXISTS `notes`;
CREATE TABLE `notes`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `student_id` bigint NOT NULL COMMENT '学生ID',
  `course_id` bigint NULL DEFAULT NULL COMMENT '课程ID',
  `chapter_id` bigint NULL DEFAULT NULL COMMENT '章节ID',
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '笔记标题',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '笔记内容',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_student_id`(`student_id` ASC) USING BTREE,
  INDEX `idx_course_id`(`course_id` ASC) USING BTREE,
  INDEX `idx_chapter_id`(`chapter_id` ASC) USING BTREE,
  CONSTRAINT `fk_notes_chapter` FOREIGN KEY (`chapter_id`) REFERENCES `chapters` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `fk_notes_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `fk_notes_student` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '笔记表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of notes
-- ----------------------------
INSERT INTO `notes` VALUES (1, 4, 1, 1, 'Spring Boot 入门笔记', 'Spring Boot是一个快速开发框架，简化了Spring应用的配置和部署。', '2025-12-28 14:17:32', '2025-12-28 14:17:32');
INSERT INTO `notes` VALUES (2, 4, 1, 2, '项目搭建要点', '使用Spring Initializr可以快速创建项目，选择需要的依赖即可。', '2025-12-29 14:17:32', '2025-12-29 14:17:32');
INSERT INTO `notes` VALUES (3, 5, 1, 1, 'Spring Boot 学习心得', 'Spring Boot的自动配置非常方便，大大减少了配置工作。', '2025-12-30 14:17:32', '2025-12-30 14:17:32');
INSERT INTO `notes` VALUES (4, 4, 2, 6, 'Vue.js 基础', 'Vue.js是一个渐进式框架，可以逐步采用。', '2025-12-31 14:17:32', '2025-12-31 14:17:32');
INSERT INTO `notes` VALUES (5, 8, NULL, NULL, '12312', '3123123', '2026-01-02 14:20:20', '2026-01-02 14:20:20');
INSERT INTO `notes` VALUES (6, 8, NULL, NULL, 'aaaaa', 'aaaaaabbbbb', '2026-01-02 14:26:58', '2026-01-02 14:27:14');

-- ----------------------------
-- Table structure for notices
-- ----------------------------
DROP TABLE IF EXISTS `notices`;
CREATE TABLE `notices`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '公告标题',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '公告内容',
  `publisher_id` bigint NULL DEFAULT NULL COMMENT '发布者ID',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_publisher_id`(`publisher_id` ASC) USING BTREE,
  INDEX `idx_create_time`(`create_time` ASC) USING BTREE,
  CONSTRAINT `fk_notices_publisher` FOREIGN KEY (`publisher_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '公告表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of notices
-- ----------------------------
INSERT INTO `notices` VALUES (1, '系统维护通知', '系统将于本周末进行维护升级，维护期间可能无法正常访问，请提前做好准备。', 1, '2025-12-26 14:17:32');
INSERT INTO `notices` VALUES (2, '新课程上线', '《MySQL 数据库优化》课程已正式上线，欢迎各位学员报名学习！', 1, '2025-12-28 14:17:32');
INSERT INTO `notices` VALUES (3, '作业提交提醒', '请各位学员注意作业提交截止时间，及时完成并提交作业。', 1, '2025-12-30 14:17:32');
INSERT INTO `notices` VALUES (4, '考试安排通知', '期中考试将于下周开始，请各位学员提前做好准备，按时参加考试。', 1, '2026-01-01 14:17:32');

-- ----------------------------
-- Table structure for questions
-- ----------------------------
DROP TABLE IF EXISTS `questions`;
CREATE TABLE `questions`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `course_id` bigint NOT NULL COMMENT '课程ID',
  `student_id` bigint NOT NULL COMMENT '学生ID',
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '问题标题',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '问题内容',
  `teacher_id` bigint NULL DEFAULT NULL COMMENT '回答的教师ID',
  `answer` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '教师回答',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'PENDING' COMMENT '状态：PENDING, ANSWERED',
  `create_time` datetime NULL DEFAULT NULL COMMENT '提问时间',
  `answer_time` datetime NULL DEFAULT NULL COMMENT '回答时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_course_id`(`course_id` ASC) USING BTREE,
  INDEX `idx_student_id`(`student_id` ASC) USING BTREE,
  INDEX `idx_teacher_id`(`teacher_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  CONSTRAINT `fk_questions_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_questions_student` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_questions_teacher` FOREIGN KEY (`teacher_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '提问表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of questions
-- ----------------------------
INSERT INTO `questions` VALUES (1, 1, 4, 'Spring Boot如何配置多数据源？', '在项目中需要连接多个数据库，请问如何配置多数据源？', 2, '可以使用@Primary和@Qualifier注解来配置多个数据源，或者使用AbstractRoutingDataSource实现动态数据源切换。', 'ANSWERED', '2025-12-28 14:17:32', '2025-12-29 14:17:32');
INSERT INTO `questions` VALUES (2, 1, 5, 'JPA查询性能优化', '使用JPA查询大量数据时性能较慢，有什么优化方法？', 2, '可以使用分页查询、批量查询、使用原生SQL、添加索引等方式来优化查询性能。', 'ANSWERED', '2025-12-30 14:17:32', '2025-12-31 14:17:32');
INSERT INTO `questions` VALUES (3, 2, 4, 'Vue组件间通信', '父子组件和兄弟组件之间如何传递数据？', 2, NULL, 'PENDING', '2026-01-01 14:17:32', NULL);
INSERT INTO `questions` VALUES (4, 2, 5, 'Vuex状态管理', '什么时候需要使用Vuex？', 2, '当应用状态需要在多个组件间共享，或者状态管理变得复杂时，建议使用Vuex。', 'ANSWERED', '2025-12-31 14:17:32', '2026-01-01 14:17:32');

-- ----------------------------
-- Table structure for student_courses
-- ----------------------------
DROP TABLE IF EXISTS `student_courses`;
CREATE TABLE `student_courses`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `student_id` bigint NOT NULL COMMENT '学生ID',
  `course_id` bigint NOT NULL COMMENT '课程ID',
  `progress` int NULL DEFAULT 0 COMMENT '学习进度 0-100',
  `enroll_time` datetime NULL DEFAULT NULL COMMENT '报名时间',
  `last_study_time` datetime NULL DEFAULT NULL COMMENT '最后学习时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_student_course`(`student_id` ASC, `course_id` ASC) USING BTREE,
  INDEX `idx_student_id`(`student_id` ASC) USING BTREE,
  INDEX `idx_course_id`(`course_id` ASC) USING BTREE,
  CONSTRAINT `fk_student_courses_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_student_courses_student` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '学生课程关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of student_courses
-- ----------------------------
INSERT INTO `student_courses` VALUES (1, 4, 1, 30, '2026-01-02 14:17:32', '2026-01-02 14:17:32');
INSERT INTO `student_courses` VALUES (2, 5, 1, 60, '2026-01-02 14:17:32', '2026-01-02 14:17:32');
INSERT INTO `student_courses` VALUES (3, 6, 1, 80, '2026-01-02 14:17:32', '2026-01-02 14:17:32');
INSERT INTO `student_courses` VALUES (4, 4, 2, 50, '2026-01-02 14:17:32', '2026-01-02 14:17:32');
INSERT INTO `student_courses` VALUES (5, 5, 2, 40, '2026-01-02 14:17:32', '2026-01-02 14:17:32');
INSERT INTO `student_courses` VALUES (6, 6, 3, 20, '2026-01-02 14:17:32', '2026-01-02 14:17:32');
INSERT INTO `student_courses` VALUES (7, 8, 1, 0, '2026-01-02 14:20:11', NULL);
INSERT INTO `student_courses` VALUES (8, 8, 2, 0, '2026-01-02 14:26:49', NULL);

-- ----------------------------
-- Table structure for submissions
-- ----------------------------
DROP TABLE IF EXISTS `submissions`;
CREATE TABLE `submissions`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `assignment_id` bigint NOT NULL COMMENT '作业ID',
  `student_id` bigint NOT NULL COMMENT '学生ID',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '提交内容',
  `file_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '文件URL',
  `score` int NULL DEFAULT NULL COMMENT '分数',
  `comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '评语',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'SUBMITTED' COMMENT '状态：SUBMITTED, GRADED',
  `submit_time` datetime NULL DEFAULT NULL COMMENT '提交时间',
  `grade_time` datetime NULL DEFAULT NULL COMMENT '批改时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_assignment_id`(`assignment_id` ASC) USING BTREE,
  INDEX `idx_student_id`(`student_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  CONSTRAINT `fk_submissions_assignment` FOREIGN KEY (`assignment_id`) REFERENCES `assignments` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_submissions_student` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '作业提交表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of submissions
-- ----------------------------
INSERT INTO `submissions` VALUES (1, 1, 4, '已完成Spring Boot项目，包含用户管理和数据CRUD功能。', NULL, 85, '完成度较高，代码结构清晰。', 'GRADED', '2025-12-31 14:17:32', '2026-01-01 14:17:32');
INSERT INTO `submissions` VALUES (2, 1, 5, '项目已完成，功能基本实现。', NULL, 100, '功能实现完整，但代码可以进一步优化。', 'GRADED', '2026-01-01 14:17:32', '2026-01-02 14:28:21');
INSERT INTO `submissions` VALUES (3, 2, 4, '已完成JPA查询练习。', NULL, NULL, NULL, 'SUBMITTED', '2026-01-02 14:17:32', NULL);
INSERT INTO `submissions` VALUES (4, 3, 4, 'Vue组件开发完成。', NULL, 90, '组件设计合理，代码质量高。', 'GRADED', '2025-12-30 14:17:32', '2025-12-31 14:17:32');

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码（明文）',
  `real_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '真实姓名',
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '邮箱',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '手机号',
  `role` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'STUDENT' COMMENT '角色：STUDENT, TEACHER, ADMIN',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `username`(`username` ASC) USING BTREE,
  INDEX `idx_username`(`username` ASC) USING BTREE,
  INDEX `idx_role`(`role` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of users
-- ----------------------------
INSERT INTO `users` VALUES (1, 'admin', '123456', '系统管理员', 'admin@example.com', '13800000001', 'ADMIN', '2026-01-02 14:17:32', '2026-01-02 14:17:32');
INSERT INTO `users` VALUES (2, 'teacher1', '123456', '张老师', 'teacher1@example.com', '13800000002', 'TEACHER', '2026-01-02 14:17:32', '2026-01-02 14:17:32');
INSERT INTO `users` VALUES (3, 'teacher2', '123456', '李老师', 'teacher2@example.com', '13800000003', 'TEACHER', '2026-01-02 14:17:32', '2026-01-02 14:17:32');
INSERT INTO `users` VALUES (4, 'student1', '123456', '学生一123', 'student1@example.com', '13800000004', 'STUDENT', '2026-01-02 14:17:32', '2026-01-02 14:29:44');
INSERT INTO `users` VALUES (5, 'student2', '123456', '学生二', 'student2@example.com', '13800000005', 'STUDENT', '2026-01-02 14:17:32', '2026-01-02 14:17:32');
INSERT INTO `users` VALUES (6, 'student3', '123456', '学生三', 'student3@example.com', '13800000006', 'STUDENT', '2026-01-02 14:17:32', '2026-01-02 14:17:32');
INSERT INTO `users` VALUES (7, 'student4', '123456', '学生四', 'student4@example.com', '13800000007', 'STUDENT', '2026-01-02 14:17:32', '2026-01-02 14:17:32');
INSERT INTO `users` VALUES (8, 'student5', '123456', '学生五', 'student5@example.com', '13800000008', 'STUDENT', '2026-01-02 14:17:32', '2026-01-02 14:17:32');

-- ----------------------------
-- Table structure for wrong_questions
-- ----------------------------
DROP TABLE IF EXISTS `wrong_questions`;
CREATE TABLE `wrong_questions`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `student_id` bigint NOT NULL COMMENT '学生ID',
  `exam_question_id` bigint NULL DEFAULT NULL COMMENT '考试题目ID',
  `assignment_id` bigint NULL DEFAULT NULL COMMENT '作业ID',
  `question` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '题目',
  `student_answer` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '学生答案',
  `correct_answer` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '正确答案',
  `explanation` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '解析',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_student_id`(`student_id` ASC) USING BTREE,
  INDEX `idx_exam_question_id`(`exam_question_id` ASC) USING BTREE,
  INDEX `idx_assignment_id`(`assignment_id` ASC) USING BTREE,
  CONSTRAINT `fk_wrong_questions_assignment` FOREIGN KEY (`assignment_id`) REFERENCES `assignments` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `fk_wrong_questions_exam_question` FOREIGN KEY (`exam_question_id`) REFERENCES `exam_questions` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `fk_wrong_questions_student` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '错题集表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wrong_questions
-- ----------------------------
INSERT INTO `wrong_questions` VALUES (1, 5, 2, NULL, 'Spring Boot默认的配置文件格式是什么？', 'B', 'C', 'Spring Boot默认使用properties格式的配置文件，也支持YAML格式。', '2026-01-01 14:17:32');
INSERT INTO `wrong_questions` VALUES (2, 5, 3, NULL, 'Spring Data JPA中如何实现自定义查询？', 'A', 'D', 'Spring Data JPA支持多种自定义查询方式，包括@Query注解、命名查询、Criteria API等。', '2026-01-01 14:17:32');
INSERT INTO `wrong_questions` VALUES (3, 5, 6, NULL, 'Vue.js的核心特性是什么？', 'C', 'D', 'Vue.js的核心特性包括数据绑定、组件化和响应式系统，这些都是Vue的核心优势。', '2026-01-01 14:17:32');

SET FOREIGN_KEY_CHECKS = 1;
