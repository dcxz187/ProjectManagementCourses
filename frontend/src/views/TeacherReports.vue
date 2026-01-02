<template>
  <div class="teacher-reports">
    <h1>学情分析报告</h1>
    <el-select v-model="selectedCourseId" placeholder="选择课程" @change="loadReport" style="margin-bottom: 20px">
      <el-option 
        v-for="course in courses" 
        :key="course.id" 
        :label="course.title" 
        :value="course.id">
      </el-option>
    </el-select>

    <el-card v-if="report">
      <h2>{{ report.courseTitle }} - 学习报告</h2>
      <el-row :gutter="20">
        <el-col :span="6">
          <el-statistic title="报名学生" :value="report.totalStudents"></el-statistic>
        </el-col>
        <el-col :span="6">
          <el-statistic title="平均进度" :value="report.averageProgress" suffix="%"></el-statistic>
        </el-col>
        <el-col :span="6">
          <el-statistic title="已完成" :value="report.completed"></el-statistic>
        </el-col>
        <el-col :span="6">
          <el-statistic title="进行中" :value="report.inProgress"></el-statistic>
        </el-col>
      </el-row>

      <el-divider />

      <h3>学习进度分布</h3>
      <el-progress :percentage="report.completed / report.totalStudents * 100" :format="() => `已完成: ${report.completed}人`"></el-progress>
      <el-progress :percentage="report.inProgress / report.totalStudents * 100" :format="() => `进行中: ${report.inProgress}人`" style="margin-top: 10px"></el-progress>
      <el-progress :percentage="report.notStarted / report.totalStudents * 100" :format="() => `未开始: ${report.notStarted}人`" style="margin-top: 10px"></el-progress>
    </el-card>
  </div>
</template>

<script>
import { getCourseLearningReport } from '../api/report'
import { getTeacherCourses } from '../api/course'
import { mapState } from 'vuex'

export default {
  name: 'TeacherReports',
  data() {
    return {
      courses: [],
      selectedCourseId: null,
      report: null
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
        if (this.courses.length > 0) {
          this.selectedCourseId = this.courses[0].id
          this.loadReport()
        }
      } catch (error) {
        this.$message.error('加载课程失败')
      }
    },
    async loadReport() {
      if (!this.selectedCourseId) return
      try {
        this.report = await getCourseLearningReport(this.selectedCourseId)
      } catch (error) {
        this.$message.error('加载报告失败')
      }
    }
  }
}
</script>

<style scoped>
.teacher-reports {
  padding: 20px;
}
</style>

