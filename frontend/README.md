# 前端项目说明

## 项目结构

```
frontend/
├── src/
│   ├── api/              # API接口封装
│   │   ├── auth.js       # 认证接口
│   │   ├── course.js     # 课程接口
│   │   ├── chapter.js    # 章节接口
│   │   ├── assignment.js # 作业接口
│   │   ├── question.js   # 提问接口
│   │   ├── discussion.js # 讨论接口
│   │   ├── exam.js       # 考试接口
│   │   ├── note.js       # 笔记接口
│   │   ├── wrongQuestion.js # 错题集接口
│   │   ├── file.js       # 文件上传下载
│   │   ├── statistics.js # 数据统计
│   │   ├── notice.js     # 公告接口
│   │   ├── report.js     # 报告接口
│   │   ├── studentCourse.js # 学生课程接口
│   │   ├── user.js       # 用户接口
│   │   └── request.js    # axios请求封装
│   ├── views/            # 页面组件
│   │   ├── Login.vue     # 登录页
│   │   ├── Register.vue  # 注册页
│   │   ├── Courses.vue   # 课程列表
│   │   ├── CourseDetail.vue # 课程详情
│   │   ├── CourseLearn.vue  # 课程学习页
│   │   ├── CourseChapters.vue # 章节管理
│   │   ├── CourseAssignments.vue # 作业管理
│   │   ├── CourseQuestions.vue # 在线提问
│   │   ├── CourseDiscussions.vue # 讨论区
│   │   ├── CourseExams.vue # 考试管理
│   │   ├── TakeExam.vue  # 参加考试
│   │   ├── MyCourses.vue # 我的课程
│   │   ├── MyNotes.vue   # 我的笔记
│   │   ├── MyWrongQuestions.vue # 错题集
│   │   ├── MyReports.vue # 学习报告
│   │   ├── TeacherCourses.vue # 教师课程
│   │   ├── TeacherReports.vue # 学情分析
│   │   ├── AdminUsers.vue # 用户管理
│   │   ├── AdminStatistics.vue # 数据统计
│   │   └── AdminNotices.vue # 公告管理
│   ├── router/           # 路由配置
│   ├── store/            # Vuex状态管理
│   ├── App.vue           # 根组件
│   └── main.js           # 入口文件
├── package.json
└── vue.config.js
```

## 已实现的功能页面

### 学生功能页面
- ✅ 登录/注册
- ✅ 课程列表和详情
- ✅ 课程学习（章节浏览、视频播放、课件下载）
- ✅ 我的课程（学习进度）
- ✅ 作业提交
- ✅ 在线提问
- ✅ 参与讨论
- ✅ 参加考试
- ✅ 我的笔记
- ✅ 错题集
- ✅ 学习报告

### 教师功能页面
- ✅ 课程管理（创建、编辑、下架）
- ✅ 章节管理
- ✅ 作业管理（创建、批改）
- ✅ 在线答疑
- ✅ 考试管理（创建、发布）
- ✅ 学情分析报告

### 管理员功能页面
- ✅ 用户管理
- ✅ 数据统计
- ✅ 公告管理

## 启动说明

1. 安装依赖：
```bash
cd frontend
npm install
```

2. 启动开发服务器：
```bash
npm run serve
```

前端服务将在 `http://localhost:8081` 启动。

## 注意事项

1. 确保后端服务运行在 `http://localhost:8082`
2. 代理配置在 `vue.config.js` 中
3. 所有API请求会自动添加JWT token（如果已登录）
4. 路由守卫会根据角色控制页面访问权限

