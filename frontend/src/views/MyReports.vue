<template>
  <div class="my-reports">
    <h1>我的学习报告</h1>
    <el-card v-if="report">
      <h2>学习进度统计</h2>
      <el-row :gutter="20">
        <el-col :span="6">
          <el-statistic title="已报名课程" :value="report.totalCourses"></el-statistic>
        </el-col>
        <el-col :span="6">
          <el-statistic title="平均进度" :value="report.averageProgress" suffix="%"></el-statistic>
        </el-col>
        <el-col :span="6">
          <el-statistic title="已提交作业" :value="report.totalAssignments"></el-statistic>
        </el-col>
        <el-col :span="6">
          <el-statistic title="已批改作业" :value="report.gradedAssignments"></el-statistic>
        </el-col>
      </el-row>

      <el-divider />

      <h2>考试统计</h2>
      <el-row :gutter="20">
        <el-col :span="6">
          <el-statistic title="参加考试" :value="report.totalExams"></el-statistic>
        </el-col>
        <el-col :span="6">
          <el-statistic title="平均分数" :value="report.averageExamScore" suffix="%"></el-statistic>
        </el-col>
      </el-row>
    </el-card>
  </div>
</template>

<script>
import { getStudentProgressReport } from '../api/report'
import { mapState } from 'vuex'

export default {
  name: 'MyReports',
  data() {
    return {
      report: null
    }
  },
  computed: {
    ...mapState(['userInfo'])
  },
  mounted() {
    this.loadReport()
  },
  methods: {
    async loadReport() {
      if (!this.userInfo || !this.userInfo.userId) {
        this.$message.error('用户信息不存在，请重新登录')
        this.$router.push('/login')
        return
      }
      try {
        this.report = await getStudentProgressReport(this.userInfo.userId)
      } catch (error) {
        this.$message.error('加载报告失败')
      }
    }
  }
}
</script>

<style scoped>
.my-reports {
  padding: 20px;
}
</style>

