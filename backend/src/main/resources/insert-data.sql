-- 在线学习平台测试数据插入语句
-- 注意：执行前请确保已执行 create-tables.sql 建表语句
-- 密码统一为：123456（明文）

-- 清空表数据（可选，如果需要重新插入数据）
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE `exam_answers`;
TRUNCATE TABLE `exam_submissions`;
TRUNCATE TABLE `exam_questions`;
TRUNCATE TABLE `exams`;
TRUNCATE TABLE `discussion_replies`;
TRUNCATE TABLE `discussions`;
TRUNCATE TABLE `questions`;
TRUNCATE TABLE `submissions`;
TRUNCATE TABLE `assignments`;
TRUNCATE TABLE `wrong_questions`;
TRUNCATE TABLE `notes`;
TRUNCATE TABLE `course_materials`;
TRUNCATE TABLE `student_courses`;
TRUNCATE TABLE `chapters`;
TRUNCATE TABLE `courses`;
TRUNCATE TABLE `notices`;
TRUNCATE TABLE `users`;
SET FOREIGN_KEY_CHECKS = 1;

-- 1. 插入用户数据
INSERT INTO `users` (`id`, `username`, `password`, `real_name`, `email`, `phone`, `role`, `create_time`, `update_time`) VALUES
(1, 'admin', '123456', '系统管理员', 'admin@example.com', '13800000001', 'ADMIN', NOW(), NOW()),
(2, 'teacher1', '123456', '张老师', 'teacher1@example.com', '13800000002', 'TEACHER', NOW(), NOW()),
(3, 'teacher2', '123456', '李老师', 'teacher2@example.com', '13800000003', 'TEACHER', NOW(), NOW()),
(4, 'student1', '123456', '学生一', 'student1@example.com', '13800000004', 'STUDENT', NOW(), NOW()),
(5, 'student2', '123456', '学生二', 'student2@example.com', '13800000005', 'STUDENT', NOW(), NOW()),
(6, 'student3', '123456', '学生三', 'student3@example.com', '13800000006', 'STUDENT', NOW(), NOW()),
(7, 'student4', '123456', '学生四', 'student4@example.com', '13800000007', 'STUDENT', NOW(), NOW()),
(8, 'student5', '123456', '学生五', 'student5@example.com', '13800000008', 'STUDENT', NOW(), NOW());

-- 2. 插入课程数据
INSERT INTO `courses` (`id`, `title`, `description`, `cover_image`, `price`, `teacher_id`, `status`, `student_count`, `create_time`, `update_time`) VALUES
(1, 'Spring Boot 实战开发', '深入学习Spring Boot框架，从入门到精通，掌握企业级应用开发技能。', NULL, 299.00, 2, 'PUBLISHED', 3, NOW(), NOW()),
(2, 'Vue.js 前端开发', '全面学习Vue.js框架，包括Vue 3新特性、组件化开发、状态管理等。', NULL, 199.00, 2, 'PUBLISHED', 2, NOW(), NOW()),
(3, 'MySQL 数据库优化', '深入理解MySQL数据库原理，学习索引优化、查询优化、性能调优等高级技巧。', NULL, 249.00, 3, 'PUBLISHED', 1, NOW(), NOW()),
(4, 'Java 基础教程', 'Java编程语言基础入门，适合零基础学员学习。', NULL, 99.00, 3, 'DRAFT', 0, NOW(), NOW());

-- 3. 插入章节数据
INSERT INTO `chapters` (`id`, `course_id`, `title`, `content`, `video_url`, `document_url`, `order_index`, `create_time`) VALUES
-- Spring Boot 课程章节
(1, 1, '第一章：Spring Boot 入门', '介绍Spring Boot的基本概念、优势和应用场景。', NULL, NULL, 1, NOW()),
(2, 1, '第二章：项目搭建', '学习如何快速搭建Spring Boot项目，配置开发环境。', NULL, NULL, 2, NOW()),
(3, 1, '第三章：核心注解', '深入理解Spring Boot的核心注解及其使用方法。', NULL, NULL, 3, NOW()),
(4, 1, '第四章：数据访问', '学习Spring Data JPA的使用，实现数据库操作。', NULL, NULL, 4, NOW()),
(5, 1, '第五章：RESTful API', '掌握RESTful API的设计和实现，学习前后端分离开发。', NULL, NULL, 5, NOW()),

-- Vue.js 课程章节
(6, 2, '第一章：Vue.js 简介', '了解Vue.js框架的特点、优势和发展历程。', NULL, NULL, 1, NOW()),
(7, 2, '第二章：Vue 基础语法', '学习Vue的基本语法，包括模板、指令、计算属性等。', NULL, NULL, 2, NOW()),
(8, 2, '第三章：组件开发', '深入学习Vue组件化开发，包括组件通信、插槽等。', NULL, NULL, 3, NOW()),
(9, 2, '第四章：Vue Router', '学习Vue Router的使用，实现单页应用路由管理。', NULL, NULL, 4, NOW()),
(10, 2, '第五章：Vuex 状态管理', '掌握Vuex状态管理，实现复杂应用的状态管理。', NULL, NULL, 5, NOW()),

-- MySQL 课程章节
(11, 3, '第一章：MySQL 基础', 'MySQL数据库基础知识，包括数据类型、表结构设计等。', NULL, NULL, 1, NOW()),
(12, 3, '第二章：SQL 查询优化', '学习SQL查询语句的优化技巧，提高查询性能。', NULL, NULL, 2, NOW()),
(13, 3, '第三章：索引优化', '深入理解MySQL索引原理，学习索引设计和优化。', NULL, NULL, 3, NOW());

-- 4. 插入学生课程关联数据
INSERT INTO `student_courses` (`id`, `student_id`, `course_id`, `progress`, `enroll_time`, `last_study_time`) VALUES
(1, 4, 1, 30, NOW(), NOW()),
(2, 5, 1, 60, NOW(), NOW()),
(3, 6, 1, 80, NOW(), NOW()),
(4, 4, 2, 50, NOW(), NOW()),
(5, 5, 2, 40, NOW(), NOW()),
(6, 6, 3, 20, NOW(), NOW());

-- 5. 插入作业数据
INSERT INTO `assignments` (`id`, `course_id`, `title`, `description`, `deadline`, `create_time`) VALUES
(1, 1, 'Spring Boot 项目实践', '完成一个基于Spring Boot的RESTful API项目，要求包含用户管理、数据CRUD等功能。', DATE_ADD(NOW(), INTERVAL 7 DAY), NOW()),
(2, 1, 'Spring Data JPA 练习', '使用Spring Data JPA实现复杂查询，包括分页、排序、条件查询等。', DATE_ADD(NOW(), INTERVAL 5 DAY), NOW()),
(3, 2, 'Vue 组件开发', '开发一个完整的Vue组件，要求包含数据绑定、事件处理、样式等。', DATE_ADD(NOW(), INTERVAL 10 DAY), NOW()),
(4, 2, 'Vue Router 路由配置', '配置Vue Router，实现多页面路由跳转和参数传递。', DATE_ADD(NOW(), INTERVAL 8 DAY), NOW());

-- 6. 插入作业提交数据
INSERT INTO `submissions` (`id`, `assignment_id`, `student_id`, `content`, `file_url`, `score`, `comment`, `status`, `submit_time`, `grade_time`) VALUES
(1, 1, 4, '已完成Spring Boot项目，包含用户管理和数据CRUD功能。', NULL, 85, '完成度较高，代码结构清晰。', 'GRADED', DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY)),
(2, 1, 5, '项目已完成，功能基本实现。', NULL, 75, '功能实现完整，但代码可以进一步优化。', 'GRADED', DATE_SUB(NOW(), INTERVAL 1 DAY), NOW()),
(3, 2, 4, '已完成JPA查询练习。', NULL, NULL, NULL, 'SUBMITTED', NOW(), NULL),
(4, 3, 4, 'Vue组件开发完成。', NULL, 90, '组件设计合理，代码质量高。', 'GRADED', DATE_SUB(NOW(), INTERVAL 3 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY));

-- 7. 插入提问数据
INSERT INTO `questions` (`id`, `course_id`, `student_id`, `title`, `content`, `teacher_id`, `answer`, `status`, `create_time`, `answer_time`) VALUES
(1, 1, 4, 'Spring Boot如何配置多数据源？', '在项目中需要连接多个数据库，请问如何配置多数据源？', 2, '可以使用@Primary和@Qualifier注解来配置多个数据源，或者使用AbstractRoutingDataSource实现动态数据源切换。', 'ANSWERED', DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 4 DAY)),
(2, 1, 5, 'JPA查询性能优化', '使用JPA查询大量数据时性能较慢，有什么优化方法？', 2, '可以使用分页查询、批量查询、使用原生SQL、添加索引等方式来优化查询性能。', 'ANSWERED', DATE_SUB(NOW(), INTERVAL 3 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY)),
(3, 2, 4, 'Vue组件间通信', '父子组件和兄弟组件之间如何传递数据？', 2, NULL, 'PENDING', DATE_SUB(NOW(), INTERVAL 1 DAY), NULL),
(4, 2, 5, 'Vuex状态管理', '什么时候需要使用Vuex？', 2, '当应用状态需要在多个组件间共享，或者状态管理变得复杂时，建议使用Vuex。', 'ANSWERED', DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY));

-- 8. 插入讨论数据
INSERT INTO `discussions` (`id`, `course_id`, `user_id`, `title`, `content`, `reply_count`, `create_time`, `update_time`) VALUES
(1, 1, 4, 'Spring Boot 最佳实践', '大家分享一下Spring Boot开发中的最佳实践和经验。', 2, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 4 DAY)),
(2, 1, 5, '关于项目部署的问题', 'Spring Boot项目如何部署到生产环境？', 1, DATE_SUB(NOW(), INTERVAL 3 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY)),
(3, 2, 4, 'Vue 3 新特性讨论', 'Vue 3相比Vue 2有哪些重要改进？', 1, DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY));

-- 9. 插入讨论回复数据
INSERT INTO `discussion_replies` (`id`, `discussion_id`, `user_id`, `content`, `create_time`) VALUES
(1, 1, 2, '建议使用Spring Boot Starter来管理依赖，保持配置简洁。', DATE_SUB(NOW(), INTERVAL 4 DAY)),
(2, 1, 5, '同意，另外建议使用配置文件外部化，便于不同环境部署。', DATE_SUB(NOW(), INTERVAL 3 DAY)),
(3, 2, 2, '可以使用Docker容器化部署，或者打包成jar文件直接运行。', DATE_SUB(NOW(), INTERVAL 2 DAY)),
(4, 3, 2, 'Vue 3主要改进包括Composition API、性能提升、更好的TypeScript支持等。', DATE_SUB(NOW(), INTERVAL 1 DAY));

-- 10. 插入考试数据
INSERT INTO `exams` (`id`, `course_id`, `title`, `description`, `duration`, `total_score`, `start_time`, `end_time`, `create_time`) VALUES
(1, 1, 'Spring Boot 期中考试', '测试对Spring Boot核心知识的掌握程度。', 60, 100, DATE_ADD(NOW(), INTERVAL 1 DAY), DATE_ADD(NOW(), INTERVAL 2 DAY), NOW()),
(2, 2, 'Vue.js 期末考试', '全面测试Vue.js框架的掌握情况。', 90, 100, DATE_ADD(NOW(), INTERVAL 3 DAY), DATE_ADD(NOW(), INTERVAL 4 DAY), NOW()),
(3, 3, 'MySQL 优化测试', '测试MySQL数据库优化相关知识。', 45, 100, DATE_ADD(NOW(), INTERVAL 5 DAY), DATE_ADD(NOW(), INTERVAL 6 DAY), NOW());

-- 11. 插入考试题目数据
INSERT INTO `exam_questions` (`id`, `exam_id`, `question`, `option_a`, `option_b`, `option_c`, `option_d`, `correct_answer`, `score`, `order_index`, `create_time`) VALUES
-- Spring Boot 考试题目
(1, 1, 'Spring Boot的核心注解是什么？', '@SpringBootApplication', '@SpringApplication', '@BootApplication', '@Application', 'A', 10, 1, NOW()),
(2, 1, 'Spring Boot默认的配置文件格式是什么？', 'XML', 'YAML', 'Properties', 'JSON', 'C', 10, 2, NOW()),
(3, 1, 'Spring Data JPA中如何实现自定义查询？', '使用@Query注解', '使用命名查询', '使用Criteria API', '以上都可以', 'D', 15, 3, NOW()),
(4, 1, 'Spring Boot如何实现跨域配置？', '使用@CrossOrigin注解', '配置CorsFilter', '使用WebMvcConfigurer', '以上都可以', 'D', 15, 4, NOW()),
(5, 1, 'Spring Boot的自动配置原理是什么？', '基于条件注解', '基于SPI机制', '基于@EnableAutoConfiguration', '以上都是', 'D', 20, 5, NOW()),

-- Vue.js 考试题目
(6, 2, 'Vue.js的核心特性是什么？', '数据绑定', '组件化', '响应式系统', '以上都是', 'D', 10, 1, NOW()),
(7, 2, 'Vue 3中Composition API的主要优势是什么？', '更好的逻辑复用', '更好的TypeScript支持', '更好的性能', '以上都是', 'D', 15, 2, NOW()),
(8, 2, 'Vue Router中如何实现路由守卫？', '使用beforeEach', '使用beforeResolve', '使用afterEach', '以上都可以', 'D', 15, 3, NOW()),
(9, 2, 'Vuex中如何修改state？', '直接修改', '通过mutations', '通过actions', 'B和C都可以', 'D', 15, 4, NOW()),
(10, 2, 'Vue组件生命周期钩子中，哪个在组件挂载后调用？', 'created', 'mounted', 'updated', 'destroyed', 'B', 10, 5, NOW()),

-- MySQL 考试题目
(11, 3, 'MySQL中哪种索引类型查询效率最高？', '普通索引', '唯一索引', '主键索引', '全文索引', 'C', 15, 1, NOW()),
(12, 3, 'MySQL查询优化的基本原则是什么？', '使用索引', '避免全表扫描', '优化SQL语句', '以上都是', 'D', 20, 2, NOW()),
(13, 3, 'MySQL中EXPLAIN命令的作用是什么？', '执行SQL语句', '分析查询计划', '优化表结构', '查看表结构', 'B', 15, 3, NOW());

-- 12. 插入考试提交数据
INSERT INTO `exam_submissions` (`id`, `exam_id`, `student_id`, `score`, `total_score`, `status`, `start_time`, `submit_time`, `grade_time`) VALUES
(1, 1, 4, 85, 100, 'GRADED', DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY)),
(2, 1, 5, 70, 100, 'GRADED', DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY)),
(3, 2, 4, 90, 100, 'GRADED', DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY));

-- 13. 插入考试答案数据
INSERT INTO `exam_answers` (`id`, `exam_submission_id`, `question_id`, `answer`, `is_correct`, `score`, `create_time`) VALUES
-- 学生4的Spring Boot考试答案
(1, 1, 1, 'A', 1, 10, DATE_SUB(NOW(), INTERVAL 1 DAY)),
(2, 1, 2, 'C', 1, 10, DATE_SUB(NOW(), INTERVAL 1 DAY)),
(3, 1, 3, 'D', 1, 15, DATE_SUB(NOW(), INTERVAL 1 DAY)),
(4, 1, 4, 'D', 1, 15, DATE_SUB(NOW(), INTERVAL 1 DAY)),
(5, 1, 5, 'D', 1, 20, DATE_SUB(NOW(), INTERVAL 1 DAY)),
(6, 1, 6, 'D', 1, 15, DATE_SUB(NOW(), INTERVAL 1 DAY)),

-- 学生5的Spring Boot考试答案
(7, 2, 1, 'A', 1, 10, DATE_SUB(NOW(), INTERVAL 1 DAY)),
(8, 2, 2, 'B', 0, 0, DATE_SUB(NOW(), INTERVAL 1 DAY)),
(9, 2, 3, 'A', 0, 0, DATE_SUB(NOW(), INTERVAL 1 DAY)),
(10, 2, 4, 'D', 1, 15, DATE_SUB(NOW(), INTERVAL 1 DAY)),
(11, 2, 5, 'D', 1, 20, DATE_SUB(NOW(), INTERVAL 1 DAY)),
(12, 2, 6, 'C', 0, 0, DATE_SUB(NOW(), INTERVAL 1 DAY)),

-- 学生4的Vue.js考试答案
(13, 3, 6, 'D', 1, 10, DATE_SUB(NOW(), INTERVAL 2 DAY)),
(14, 3, 7, 'D', 1, 15, DATE_SUB(NOW(), INTERVAL 2 DAY)),
(15, 3, 8, 'D', 1, 15, DATE_SUB(NOW(), INTERVAL 2 DAY)),
(16, 3, 9, 'D', 1, 15, DATE_SUB(NOW(), INTERVAL 2 DAY)),
(17, 3, 10, 'B', 1, 10, DATE_SUB(NOW(), INTERVAL 2 DAY));

-- 14. 插入笔记数据
INSERT INTO `notes` (`id`, `student_id`, `course_id`, `chapter_id`, `title`, `content`, `create_time`, `update_time`) VALUES
(1, 4, 1, 1, 'Spring Boot 入门笔记', 'Spring Boot是一个快速开发框架，简化了Spring应用的配置和部署。', DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(2, 4, 1, 2, '项目搭建要点', '使用Spring Initializr可以快速创建项目，选择需要的依赖即可。', DATE_SUB(NOW(), INTERVAL 4 DAY), DATE_SUB(NOW(), INTERVAL 4 DAY)),
(3, 5, 1, 1, 'Spring Boot 学习心得', 'Spring Boot的自动配置非常方便，大大减少了配置工作。', DATE_SUB(NOW(), INTERVAL 3 DAY), DATE_SUB(NOW(), INTERVAL 3 DAY)),
(4, 4, 2, 6, 'Vue.js 基础', 'Vue.js是一个渐进式框架，可以逐步采用。', DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY));

-- 15. 插入错题集数据
INSERT INTO `wrong_questions` (`id`, `student_id`, `exam_question_id`, `assignment_id`, `question`, `student_answer`, `correct_answer`, `explanation`, `create_time`) VALUES
(1, 5, 2, NULL, 'Spring Boot默认的配置文件格式是什么？', 'B', 'C', 'Spring Boot默认使用properties格式的配置文件，也支持YAML格式。', DATE_SUB(NOW(), INTERVAL 1 DAY)),
(2, 5, 3, NULL, 'Spring Data JPA中如何实现自定义查询？', 'A', 'D', 'Spring Data JPA支持多种自定义查询方式，包括@Query注解、命名查询、Criteria API等。', DATE_SUB(NOW(), INTERVAL 1 DAY)),
(3, 5, 6, NULL, 'Vue.js的核心特性是什么？', 'C', 'D', 'Vue.js的核心特性包括数据绑定、组件化和响应式系统，这些都是Vue的核心优势。', DATE_SUB(NOW(), INTERVAL 1 DAY));

-- 16. 插入课程资料数据
INSERT INTO `course_materials` (`id`, `course_id`, `chapter_id`, `file_name`, `file_url`, `file_type`, `file_size`, `uploader_id`, `upload_time`) VALUES
(1, 1, 1, 'Spring Boot入门课件.pdf', '/materials/springboot-intro.pdf', 'DOCUMENT', 2048000, 2, DATE_SUB(NOW(), INTERVAL 5 DAY)),
(2, 1, 2, '项目搭建视频.mp4', '/materials/project-setup.mp4', 'VIDEO', 52428800, 2, DATE_SUB(NOW(), INTERVAL 4 DAY)),
(3, 2, 6, 'Vue.js基础教程.pdf', '/materials/vue-basics.pdf', 'DOCUMENT', 1536000, 2, DATE_SUB(NOW(), INTERVAL 3 DAY)),
(4, 2, 7, 'Vue语法示例代码.zip', '/materials/vue-examples.zip', 'DOCUMENT', 1024000, 2, DATE_SUB(NOW(), INTERVAL 2 DAY));

-- 17. 插入公告数据
INSERT INTO `notices` (`id`, `title`, `content`, `publisher_id`, `create_time`) VALUES
(1, '系统维护通知', '系统将于本周末进行维护升级，维护期间可能无法正常访问，请提前做好准备。', 1, DATE_SUB(NOW(), INTERVAL 7 DAY)),
(2, '新课程上线', '《MySQL 数据库优化》课程已正式上线，欢迎各位学员报名学习！', 1, DATE_SUB(NOW(), INTERVAL 5 DAY)),
(3, '作业提交提醒', '请各位学员注意作业提交截止时间，及时完成并提交作业。', 1, DATE_SUB(NOW(), INTERVAL 3 DAY)),
(4, '考试安排通知', '期中考试将于下周开始，请各位学员提前做好准备，按时参加考试。', 1, DATE_SUB(NOW(), INTERVAL 1 DAY));

-- 更新讨论表的回复数
UPDATE `discussions` SET `reply_count` = 2 WHERE `id` = 1;
UPDATE `discussions` SET `reply_count` = 1 WHERE `id` = 2;
UPDATE `discussions` SET `reply_count` = 1 WHERE `id` = 3;

-- 更新课程的学习人数（根据student_courses表统计）
UPDATE `courses` SET `student_count` = (SELECT COUNT(*) FROM `student_courses` WHERE `course_id` = 1) WHERE `id` = 1;
UPDATE `courses` SET `student_count` = (SELECT COUNT(*) FROM `student_courses` WHERE `course_id` = 2) WHERE `id` = 2;
UPDATE `courses` SET `student_count` = (SELECT COUNT(*) FROM `student_courses` WHERE `course_id` = 3) WHERE `id` = 3;

