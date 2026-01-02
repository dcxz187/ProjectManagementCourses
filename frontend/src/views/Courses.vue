<template>
  <div class="courses-container">
    <div class="header">
      <h1>课程列表</h1>
      <div class="actions">
        <el-button v-if="userInfo && userInfo.role === 'TEACHER'" @click="showCreateDialog = true" type="primary">
          创建课程
        </el-button>
        <el-button v-if="userInfo && userInfo.role === 'STUDENT'" @click="$router.push('/my-courses')">
          我的课程
        </el-button>
        <el-button v-if="userInfo && userInfo.role === 'TEACHER'" @click="$router.push('/teacher/courses')">
          我的课程
        </el-button>
        <el-button v-if="userInfo && userInfo.role === 'ADMIN'" @click="$router.push('/admin/users')">
          用户管理
        </el-button>
        <el-button v-if="userInfo && userInfo.role === 'ADMIN'" @click="$router.push('/admin/statistics')">
          数据统计
        </el-button>
        <el-button v-if="userInfo && userInfo.role === 'ADMIN'" @click="$router.push('/admin/notices')">
          公告管理
        </el-button>
      </div>
    </div>

    <el-row :gutter="20">
      <el-col :span="6" v-for="course in courses" :key="course.id">
        <el-card class="course-card" @click="goToDetail(course.id)">
          <div class="course-cover">
            <img v-if="course.coverImage" :src="course.coverImage" alt="课程封面">
            <div v-else class="no-cover">暂无封面</div>
          </div>
          <h3>{{ course.title }}</h3>
          <p class="description">{{ course.description }}</p>
          <div class="course-info">
            <span class="price">¥{{ course.price || 0 }}</span>
            <span class="students">{{ course.studentCount || 0 }}人学习</span>
          </div>
        </el-card>
      </el-col>
    </el-row>

    <el-dialog v-model="showCreateDialog" title="创建课程" width="600px">
      <el-form :model="courseForm" label-width="100px">
        <el-form-item label="课程标题">
          <el-input v-model="courseForm.title"></el-input>
        </el-form-item>
        <el-form-item label="课程描述">
          <el-input v-model="courseForm.description" type="textarea" :rows="4"></el-input>
        </el-form-item>
        <el-form-item label="价格">
          <el-input-number v-model="courseForm.price" :min="0"></el-input-number>
        </el-form-item>
        <el-form-item label="状态">
          <el-select v-model="courseForm.status">
            <el-option label="草稿" value="DRAFT"></el-option>
            <el-option label="已发布" value="PUBLISHED"></el-option>
          </el-select>
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="showCreateDialog = false">取消</el-button>
        <el-button type="primary" @click="handleCreateCourse">创建</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script>
import { getCourses, createCourse } from '../api/course'
import { mapState } from 'vuex'

export default {
  name: 'Courses',
  data() {
    return {
      courses: [],
      showCreateDialog: false,
      courseForm: {
        title: '',
        description: '',
        price: 0,
        status: 'DRAFT'
      }
    }
  },
  computed: {
    ...mapState(['userInfo'])
  },
  mounted() {
    this.loadCourses()
  },
  methods: {
    async loadCourses() {
      try {
        this.courses = await getCourses()
      } catch (error) {
        this.$message.error('加载课程失败')
      }
    },
    goToDetail(id) {
      this.$router.push(`/course/${id}`)
    },
    async handleCreateCourse() {
      if (!this.userInfo || !this.userInfo.userId) {
        this.$message.error('用户信息不存在，请重新登录')
        this.$router.push('/login')
        return
      }
      try {
        await createCourse(this.courseForm, this.userInfo.userId)
        this.$message.success('创建成功')
        this.showCreateDialog = false
        this.loadCourses()
      } catch (error) {
        this.$message.error('创建失败')
      }
    }
  }
}
</script>

<style scoped>
.courses-container {
  padding: 20px;
}

.header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
}

.actions {
  display: flex;
  gap: 10px;
}

.course-card {
  margin-bottom: 20px;
  cursor: pointer;
  transition: transform 0.3s;
}

.course-card:hover {
  transform: translateY(-5px);
}

.course-cover {
  width: 100%;
  height: 150px;
  background: #f5f5f5;
  margin-bottom: 10px;
  display: flex;
  align-items: center;
  justify-content: center;
}

.course-cover img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.no-cover {
  color: #999;
}

.description {
  color: #666;
  font-size: 14px;
  overflow: hidden;
  text-overflow: ellipsis;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
}

.course-info {
  display: flex;
  justify-content: space-between;
  margin-top: 10px;
}

.price {
  color: #f56c6c;
  font-weight: bold;
}
</style>

