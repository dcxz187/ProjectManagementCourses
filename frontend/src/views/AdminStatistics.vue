<template>
  <div class="admin-statistics">
    <h1>平台数据统计</h1>
    <el-card v-if="statistics">
      <el-row :gutter="20">
        <el-col :span="6">
          <el-card>
            <el-statistic title="总用户数" :value="statistics.totalUsers"></el-statistic>
            <div style="margin-top: 10px">
              <span>学生: {{ statistics.studentCount }}</span>
              <span style="margin-left: 10px">教师: {{ statistics.teacherCount }}</span>
              <span style="margin-left: 10px">管理员: {{ statistics.adminCount }}</span>
            </div>
          </el-card>
        </el-col>
        <el-col :span="6">
          <el-card>
            <el-statistic title="总课程数" :value="statistics.totalCourses"></el-statistic>
            <div style="margin-top: 10px">
              <span>已发布: {{ statistics.publishedCourses }}</span>
            </div>
          </el-card>
        </el-col>
        <el-col :span="6">
          <el-card>
            <el-statistic title="总报名数" :value="statistics.totalEnrollments"></el-statistic>
          </el-card>
        </el-col>
        <el-col :span="6">
          <el-card>
            <el-statistic title="总作业数" :value="statistics.totalAssignments"></el-statistic>
            <div style="margin-top: 10px">
              <span>已批改: {{ statistics.gradedSubmissions }}</span>
            </div>
          </el-card>
        </el-col>
      </el-row>

      <el-row :gutter="20" style="margin-top: 20px">
        <el-col :span="6">
          <el-card>
            <el-statistic title="总考试数" :value="statistics.totalExams"></el-statistic>
          </el-card>
        </el-col>
        <el-col :span="6">
          <el-card>
            <el-statistic title="考试提交数" :value="statistics.totalExamSubmissions"></el-statistic>
          </el-card>
        </el-col>
        <el-col :span="6">
          <el-card>
            <el-statistic title="讨论数" :value="statistics.totalDiscussions"></el-statistic>
          </el-card>
        </el-col>
      </el-row>
    </el-card>
  </div>
</template>

<script>
import { getPlatformStatistics } from '../api/statistics'

export default {
  name: 'AdminStatistics',
  data() {
    return {
      statistics: null
    }
  },
  mounted() {
    this.loadStatistics()
  },
  methods: {
    async loadStatistics() {
      try {
        this.statistics = await getPlatformStatistics()
      } catch (error) {
        this.$message.error('加载统计失败')
      }
    }
  }
}
</script>

<style scoped>
.admin-statistics {
  padding: 20px;
}
</style>

