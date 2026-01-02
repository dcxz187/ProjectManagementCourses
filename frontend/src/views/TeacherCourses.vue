<template>
  <div class="teacher-courses">
    <h1>我的课程</h1>
    <el-table :data="courses" style="width: 100%">
      <el-table-column prop="title" label="课程名称"></el-table-column>
      <el-table-column prop="status" label="状态"></el-table-column>
      <el-table-column prop="studentCount" label="学习人数"></el-table-column>
      <el-table-column label="操作">
        <template #default="scope">
          <el-button @click="editCourse(scope.row)">编辑</el-button>
          <el-button type="danger" @click="deleteCourse(scope.row.id)">删除</el-button>
        </template>
      </el-table-column>
    </el-table>
  </div>
</template>

<script>
import { getTeacherCourses, deleteCourse } from '../api/course'
import { mapState } from 'vuex'

export default {
  name: 'TeacherCourses',
  data() {
    return {
      courses: []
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
        this.courses = await getTeacherCourses(this.userInfo.userId)
      } catch (error) {
        this.$message.error('加载失败')
      }
    },
    editCourse(course) {
      this.$router.push(`/course/${course.id}`)
    },
    async deleteCourse(id) {
      try {
        await deleteCourse(id)
        this.$message.success('删除成功')
        this.loadCourses()
      } catch (error) {
        this.$message.error('删除失败')
      }
    }
  }
}
</script>

<style scoped>
.teacher-courses {
  padding: 20px;
}
</style>

