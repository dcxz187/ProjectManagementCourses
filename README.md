# 在线学习平台

基于 Spring Boot + Vue 的在线学习管理系统，支持学生、教师、管理员三种角色。

## 功能特性

### 学生功能
- 注册登录
- 浏览与选购课程
- 在线学习（查看课程内容）
- 查看个人学习进度
- 报名课程

### 教师功能
- 创建、更新、下架课程
- 管理课程章节和内容
- 查看学生学习进度
- 管理自己的课程

### 管理员功能
- 用户管理（增删改查）
- 权限分配
- 系统数据统计

## 技术栈

### 后端
- Spring Boot 2.7.0
- Spring Data JPA
- Spring Security
- MySQL
- JWT 认证

### 前端
- Vue 3
- Vue Router
- Vuex
- Element Plus
- Axios

## 项目结构

```
ProjectManagementCourses/
├── backend/                 # Spring Boot 后端
│   ├── src/
│   │   └── main/
│   │       ├── java/com/example/learning/
│   │       │   ├── controller/    # 控制器层
│   │       │   ├── service/       # 服务层
│   │       │   ├── repository/    # 数据访问层
│   │       │   ├── entity/        # 实体类
│   │       │   ├── dto/           # 数据传输对象
│   │       │   ├── config/        # 配置类
│   │       │   └── util/          # 工具类
│   │       └── resources/
│   │           └── application.yml
│   └── pom.xml
├── frontend/               # Vue 前端
│   ├── src/
│   │   ├── api/            # API 接口
│   │   ├── views/          # 页面组件
│   │   ├── router/         # 路由配置
│   │   ├── store/          # 状态管理
│   │   └── App.vue
│   ├── package.json
│   └── vue.config.js
└── README.md
```

## 快速开始

### 环境要求
- JDK 1.8+
- Maven 3.6+
- Node.js 14+
- MySQL 5.7+

### 数据库配置

1. 创建数据库：
```sql
CREATE DATABASE learning_platform CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

2. 修改 `backend/src/main/resources/application.yml` 中的数据库连接信息：
```yaml
spring:
  datasource:
    url: jdbc:mysql://localhost:3306/learning_platform?useUnicode=true&characterEncoding=utf8&useSSL=false&serverTimezone=Asia/Shanghai
    username: root
    password: your_password
```

### 后端启动

1. 进入后端目录：
```bash
cd backend
```

2. 使用 Maven 构建项目：
```bash
mvn clean install
```

3. 运行 Spring Boot 应用：
```bash
mvn spring-boot:run
```

后端服务将在 `http://localhost:8082` 启动。

### 前端启动

1. 进入前端目录：
```bash
cd frontend
```

2. 安装依赖：
```bash
npm install
```

3. 启动开发服务器：
```bash
npm run serve
```

前端服务将在 `http://localhost:8081` 启动。

## 使用说明

### 注册账号

1. 访问 `http://localhost:8081/register`
2. 填写注册信息，选择角色（学生或教师）
3. 点击注册

### 登录

1. 访问 `http://localhost:8081/login`
2. 输入用户名和密码
3. 点击登录

### 学生操作

- 浏览课程：在课程列表页面查看所有已发布的课程
- 报名课程：点击课程详情页面的"立即报名"按钮
- 查看我的课程：在导航栏点击"我的课程"查看已报名的课程和学习进度

### 教师操作

- 创建课程：在课程列表页面点击"创建课程"按钮
- 管理课程：在"我的课程"页面可以编辑和删除自己创建的课程

### 管理员操作

- 用户管理：在导航栏点击"用户管理"可以查看、编辑、删除所有用户

## API 接口

### 认证接口
- `POST /api/auth/register` - 用户注册
- `POST /api/auth/login` - 用户登录

### 课程接口
- `GET /api/courses/public` - 获取已发布课程列表
- `GET /api/courses/{id}` - 获取课程详情
- `POST /api/courses` - 创建课程（教师）
- `PUT /api/courses/{id}` - 更新课程（教师）
- `DELETE /api/courses/{id}` - 删除课程（教师）

### 学生课程接口
- `POST /api/student-courses/enroll` - 报名课程
- `GET /api/student-courses/student/{studentId}` - 获取学生的课程列表
- `PUT /api/student-courses/{id}/progress` - 更新学习进度

### 用户管理接口
- `GET /api/users` - 获取所有用户（管理员）
- `GET /api/users/{id}` - 获取用户详情
- `PUT /api/users/{id}` - 更新用户信息
- `DELETE /api/users/{id}` - 删除用户

## 注意事项

1. 首次运行会自动创建数据库表结构（JPA ddl-auto: update）
2. 文件上传功能需要配置上传路径（在 application.yml 中）
3. JWT token 有效期默认为 24 小时
4. 前端代理配置在 `vue.config.js` 中，确保后端服务运行在 8082 端口

## 许可证

MIT License

