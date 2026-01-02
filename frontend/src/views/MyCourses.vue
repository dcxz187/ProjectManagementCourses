<template>
  <div class="my-courses">
    <h1>我的课程</h1>
    <el-table :data="studentCourses" style="width: 100%">
      <el-table-column prop="course.title" label="课程名称"></el-table-column>
      <el-table-column prop="progress" label="学习进度">
        <template #default="scope">
          <el-progress :percentage="scope.row.progress"></el-progress>
        </template>
      </el-table-column>
      <el-table-column prop="enrollTime" label="报名时间"></el-table-column>
      <el-table-column label="操作">
        <template #default="scope">
          <el-button @click="goToCourse(scope.row.course.id)">继续学习</el-button>
        </template>
      </el-table-column>
    </el-table>
  </div>
</template>

<script>
import { getStudentCourses } from '../api/studentCourse'
import { mapState } from 'vuex'

export default {
  name: 'MyCourses',
  data() {
    return {
      studentCourses: []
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
      if (!this.userInfo || !this.userInfo.userId) {
        this.$message.error('用户信息不存在，请重新登录')
        this.$router.push('/login')
        return
      }
      try {
        this.studentCourses = await getStudentCourses(this.userInfo.userId)
      } catch (error) {
        this.$message.error('加载失败')
      }
    },
    goToCourse(id) {
      this.$router.push(`/course/${id}/learn`)
    }
  }
}
</script>

<style scoped>
.my-courses {
  padding: 20px;
}
</style>

