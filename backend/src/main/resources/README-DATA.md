# 测试数据说明

## 文件说明

- `insert-data.sql` - 测试数据插入SQL语句

## 使用方法

### 1. 执行顺序

**重要：必须先执行 `create-tables.sql` 建表语句，再执行 `insert-data.sql` 插入数据！**

```bash
# 步骤1：执行建表语句
mysql -u root -p learning_platform < create-tables.sql

# 步骤2：执行数据插入语句
mysql -u root -p learning_platform < insert-data.sql
```

### 2. 数据说明

#### 用户数据（8个用户）
- **管理员**：admin (密码: 123456)
- **教师**：teacher1, teacher2 (密码: 123456)
- **学生**：student1, student2, student3, student4, student5 (密码: 123456)

#### 课程数据（4门课程）
1. **Spring Boot 实战开发** - 已发布，299元，3人学习
2. **Vue.js 前端开发** - 已发布，199元，2人学习
3. **MySQL 数据库优化** - 已发布，249元，1人学习
4. **Java 基础教程** - 草稿，99元，0人学习

#### 章节数据
- Spring Boot 课程：5个章节
- Vue.js 课程：5个章节
- MySQL 课程：3个章节

#### 学习数据
- 学生课程关联：6条记录
- 作业：4个作业
- 作业提交：4条记录（部分已批改）
- 提问：4个问题（部分已回答）
- 讨论：3个讨论主题，4条回复
- 考试：3场考试
- 考试题目：13道题目
- 考试提交：3条记录
- 笔记：4条笔记
- 错题集：3条记录
- 课程资料：4个文件
- 公告：4条公告

## 测试账号

### 管理员
- 用户名：`admin`
- 密码：`123456`
- 功能：用户管理、数据统计、公告管理

### 教师
- 用户名：`teacher1` 或 `teacher2`
- 密码：`123456`
- 功能：课程管理、作业批改、在线答疑、考试管理

### 学生
- 用户名：`student1` 到 `student5`
- 密码：`123456`
- 功能：课程学习、作业提交、在线提问、参加考试、笔记管理

## 注意事项

1. **密码**：所有测试账号密码统一为 `123456`（明文存储）
2. **数据完整性**：数据已设置外键关联，删除数据时请注意外键约束
3. **时间字段**：使用 `NOW()` 函数生成当前时间，部分数据使用 `DATE_SUB` 和 `DATE_ADD` 生成历史或未来时间
4. **重复执行**：SQL文件开头包含 `TRUNCATE` 语句，可以重复执行以重置数据

## 数据重置

如果需要清空所有数据并重新插入：

```sql
-- 方式1：直接执行 insert-data.sql（文件开头已包含TRUNCATE语句）
mysql -u root -p learning_platform < insert-data.sql

-- 方式2：手动执行清空和插入
SET FOREIGN_KEY_CHECKS = 0;
-- 执行所有TRUNCATE语句
SET FOREIGN_KEY_CHECKS = 1;
-- 执行所有INSERT语句
```

## 数据扩展

如果需要添加更多测试数据，可以参考现有数据的格式，修改 `insert-data.sql` 文件添加新的INSERT语句。
