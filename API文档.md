# 在线学习平台 API 文档

## 基础信息
- 基础URL: `http://localhost:8082/api`
- 所有接口支持跨域（CORS）

## 认证接口

### 用户注册
- **POST** `/auth/register`
- 请求体：
```json
{
  "username": "string",
  "password": "string",
  "realName": "string",
  "email": "string",
  "phone": "string",
  "role": "STUDENT|TEACHER"
}
```

### 用户登录
- **POST** `/auth/login`
- 请求体：
```json
{
  "username": "string",
  "password": "string"
}
```

## 课程管理

### 获取已发布课程
- **GET** `/courses/public`

### 获取所有课程（管理员）
- **GET** `/courses`

### 获取课程详情
- **GET** `/courses/{id}`

### 获取教师的课程
- **GET** `/courses/teacher/{teacherId}`

### 创建课程（教师）
- **POST** `/courses?teacherId={teacherId}`
- 请求体：Course对象

### 更新课程
- **PUT** `/courses/{id}`
- 请求体：Course对象

### 更新课程状态（下架/发布）
- **PUT** `/courses/{id}/status`
- 请求体：`{"status": "PUBLISHED|OFFLINE|DRAFT"}`

### 删除课程
- **DELETE** `/courses/{id}`

## 章节管理

### 获取课程章节
- **GET** `/chapters/course/{courseId}`

### 获取章节详情
- **GET** `/chapters/{id}`

### 创建章节（教师）
- **POST** `/chapters`
- 请求体：
```json
{
  "courseId": 1,
  "title": "string",
  "content": "string",
  "videoUrl": "string",
  "documentUrl": "string",
  "orderIndex": 1
}
```

### 更新章节
- **PUT** `/chapters/{id}`

### 删除章节
- **DELETE** `/chapters/{id}`

## 学生课程

### 报名课程
- **POST** `/student-courses/enroll`
- 请求体：`{"studentId": 1, "courseId": 1}`

### 获取学生的课程
- **GET** `/student-courses/student/{studentId}`

### 更新学习进度
- **PUT** `/student-courses/{id}/progress`
- 请求体：`{"progress": 50}`

## 作业管理

### 获取课程作业
- **GET** `/assignments/course/{courseId}`

### 获取作业详情
- **GET** `/assignments/{id}`

### 创建作业（教师）
- **POST** `/assignments`
- 请求体：
```json
{
  "courseId": 1,
  "title": "string",
  "description": "string",
  "deadline": "2024-12-31T23:59:59"
}
```

### 更新作业
- **PUT** `/assignments/{id}`

### 删除作业
- **DELETE** `/assignments/{id}`

### 提交作业（学生）
- **POST** `/assignments/{assignmentId}/submit`
- 请求体：
```json
{
  "studentId": 1,
  "content": "string",
  "fileUrl": "string"
}
```

### 批改作业（教师）
- **PUT** `/assignments/submissions/{submissionId}/grade`
- 请求体：
```json
{
  "score": 85,
  "comment": "string"
}
```

### 获取作业提交列表
- **GET** `/assignments/{assignmentId}/submissions`

### 获取学生的作业提交
- **GET** `/assignments/student/{studentId}/submissions`

## 在线提问

### 获取课程问题
- **GET** `/questions/course/{courseId}`

### 获取待回答问题
- **GET** `/questions/course/{courseId}/pending`

### 提问（学生）
- **POST** `/questions/ask`
- 请求体：
```json
{
  "courseId": 1,
  "studentId": 1,
  "title": "string",
  "content": "string"
}
```

### 回答问题（教师）
- **PUT** `/questions/{questionId}/answer`
- 请求体：
```json
{
  "teacherId": 1,
  "answer": "string"
}
```

### 获取学生的问题
- **GET** `/questions/student/{studentId}`

### 获取教师的问题
- **GET** `/questions/teacher/{teacherId}`

## 讨论区

### 获取课程讨论
- **GET** `/discussions/course/{courseId}`

### 创建讨论
- **POST** `/discussions`
- 请求体：
```json
{
  "courseId": 1,
  "userId": 1,
  "title": "string",
  "content": "string"
}
```

### 回复讨论
- **POST** `/discussions/{discussionId}/reply`
- 请求体：
```json
{
  "userId": 1,
  "content": "string"
}
```

### 获取讨论回复
- **GET** `/discussions/{discussionId}/replies`

## 考试功能

### 获取课程考试
- **GET** `/exams/course/{courseId}`

### 创建考试（教师）
- **POST** `/exams`
- 请求体：
```json
{
  "courseId": 1,
  "title": "string",
  "description": "string",
  "duration": 60,
  "totalScore": 100,
  "startTime": "2024-01-01T00:00:00",
  "endTime": "2024-01-01T23:59:59"
}
```

### 添加考试题目
- **POST** `/exams/{examId}/questions`
- 请求体：ExamQuestion对象

### 获取考试题目
- **GET** `/exams/{examId}/questions`

### 开始考试（学生）
- **POST** `/exams/{examId}/start`
- 请求体：`{"studentId": 1}`

### 提交考试
- **POST** `/exams/submissions/{submissionId}/submit`
- 请求体：
```json
{
  "answers": {
    "1": "A",
    "2": "B"
  }
}
```

### 获取考试提交列表
- **GET** `/exams/{examId}/submissions`

### 获取学生的考试提交
- **GET** `/exams/student/{studentId}/submissions`

## 笔记功能

### 获取学生笔记
- **GET** `/notes/student/{studentId}`

### 获取课程笔记
- **GET** `/notes/student/{studentId}/course/{courseId}`

### 创建笔记
- **POST** `/notes?studentId={studentId}`
- 请求体：Note对象

### 更新笔记
- **PUT** `/notes/{id}`

### 删除笔记
- **DELETE** `/notes/{id}`

### 获取笔记详情
- **GET** `/notes/{id}`

## 错题集

### 获取学生错题
- **GET** `/wrong-questions/student/{studentId}`

### 添加错题
- **POST** `/wrong-questions?studentId={studentId}`
- 请求体：WrongQuestion对象

### 删除错题
- **DELETE** `/wrong-questions/{id}`

## 文件上传下载

### 上传文件
- **POST** `/files/upload?folder={folder}`
- Content-Type: `multipart/form-data`
- 参数：`file` (文件)

### 下载文件
- **GET** `/files/download/{folder}/{filename}`

## 数据统计

### 平台统计（管理员）
- **GET** `/statistics/platform`
- 返回：用户数、课程数、报名数、作业数、考试数等

### 课程统计
- **GET** `/statistics/course/{courseId}`
- 返回：报名数、作业数、提交数等

## 学情报告

### 学生学习进度报告
- **GET** `/reports/student/{studentId}/progress`
- 返回：课程进度、作业统计、考试统计等

### 课程学习报告（教师）
- **GET** `/reports/course/{courseId}/learning`
- 返回：学生进度分布、平均进度等

## 公告管理

### 获取所有公告
- **GET** `/notices`

### 获取公告详情
- **GET** `/notices/{id}`

### 创建公告（管理员）
- **POST** `/notices`
- 请求体：
```json
{
  "publisherId": 1,
  "title": "string",
  "content": "string"
}
```

### 更新公告
- **PUT** `/notices/{id}`

### 删除公告
- **DELETE** `/notices/{id}`

## 用户管理（管理员）

### 获取所有用户
- **GET** `/users`

### 获取用户详情
- **GET** `/users/{id}`

### 更新用户
- **PUT** `/users/{id}`

### 删除用户
- **DELETE** `/users/{id}`

## 功能实现总结

### ✅ 学生功能
- [x] 注册登录
- [x] 浏览与选购课程
- [x] 在线学习（查看章节内容）
- [x] 下载课件（文件下载）
- [x] 在线提问
- [x] 参与讨论
- [x] 提交作业
- [x] 参加考试
- [x] 查看笔记
- [x] 查看错题集
- [x] 查看个人学习进度
- [x] 接收系统通知（公告）
- [x] 查询成绩报告

### ✅ 教师功能
- [x] 创建、更新、下架课程
- [x] 上传教学资料（文件上传）
- [x] 管理课程章节和内容
- [x] 进行在线答疑
- [x] 批改作业
- [x] 发布与评阅试卷
- [x] 与学生互动交流（讨论）
- [x] 查看学生学习进度
- [x] 获取学情分析报告
- [x] 跟踪学生成绩与课堂表现

### ✅ 管理员功能
- [x] 用户管理（增删改、权限分配）
- [x] 系统参数配置（通过配置文件）
- [x] 公告发布
- [x] 课程审核与管理（更新课程状态）
- [x] 平台数据统计与分析
- [x] 互动社区维护（讨论管理）

## 注意事项

1. 所有时间字段使用 ISO 8601 格式：`yyyy-MM-ddTHH:mm:ss`
2. 密码使用明文存储（不加密）
3. 文件上传路径在 `application.yml` 中配置
4. 所有接口返回 JSON 格式
5. 错误信息在响应体中返回，HTTP 状态码表示请求结果

