# 数据库建表说明

## 文件说明

- `create-tables.sql` - 完整的数据库建表SQL语句

## 使用方法

### 1. 创建数据库

```sql
CREATE DATABASE IF NOT EXISTS `learning_platform` 
DEFAULT CHARACTER SET utf8mb4 
COLLATE utf8mb4_unicode_ci;
```

### 2. 执行建表SQL

在MySQL客户端或工具中执行 `create-tables.sql` 文件：

```bash
# 方式1：使用mysql命令行
mysql -u root -p learning_platform < create-tables.sql

# 方式2：在MySQL客户端中
source create-tables.sql;

# 方式3：直接复制SQL内容到MySQL工具中执行
```

### 3. 验证表是否创建成功

```sql
USE learning_platform;
SHOW TABLES;
```

应该看到以下17张表：
- users
- courses
- chapters
- student_courses
- assignments
- submissions
- questions
- discussions
- discussion_replies
- exams
- exam_questions
- exam_submissions
- exam_answers
- notes
- wrong_questions
- course_materials
- notices

## 表结构说明

### 核心表
1. **users** - 用户表（学生、教师、管理员）
2. **courses** - 课程表
3. **chapters** - 章节表
4. **student_courses** - 学生课程关联表（学习进度）

### 学习互动表
5. **assignments** - 作业表
6. **submissions** - 作业提交表
7. **questions** - 在线提问表
8. **discussions** - 讨论表
9. **discussion_replies** - 讨论回复表

### 考试相关表
10. **exams** - 考试表
11. **exam_questions** - 考试题目表
12. **exam_submissions** - 考试提交表
13. **exam_answers** - 考试答案表

### 学习辅助表
14. **notes** - 笔记表
15. **wrong_questions** - 错题集表
16. **course_materials** - 课程资料表
17. **notices** - 公告表

## 注意事项

1. **字符集**：所有表使用 `utf8mb4` 字符集，支持中文和emoji
2. **外键约束**：已设置外键约束，删除主表记录时会自动处理关联数据
3. **索引**：已为常用查询字段创建索引，提高查询性能
4. **默认值**：部分字段设置了合理的默认值
5. **时间字段**：使用 `DATETIME` 类型存储时间

## 配置说明

在 `application.yml` 中，`ddl-auto` 已设置为 `none`，表示不自动创建表，需要手动执行SQL建表。

如果需要恢复自动建表，可以修改为：
```yaml
spring:
  jpa:
    hibernate:
      ddl-auto: update  # 或 validate, create, create-drop
```

