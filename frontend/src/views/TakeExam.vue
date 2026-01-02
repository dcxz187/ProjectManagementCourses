<template>
  <div class="take-exam">
    <el-card v-if="exam">
      <div class="exam-header">
        <h2>{{ exam.title }}</h2>
        <div class="exam-info">
          <span>时长：{{ exam.duration }}分钟</span>
          <span>总分：{{ exam.totalScore }}分</span>
          <span v-if="timer">剩余时间：{{ formatTime(timer) }}</span>
        </div>
      </div>

      <el-form v-if="questions.length > 0">
        <div v-for="(question, index) in questions" :key="question.id" class="question-item">
          <h3>{{ index + 1 }}. {{ question.question }} ({{ question.score }}分)</h3>
          <el-radio-group v-model="answers[question.id]">
            <el-radio label="A" v-if="question.optionA">{{ question.optionA }}</el-radio>
            <el-radio label="B" v-if="question.optionB">{{ question.optionB }}</el-radio>
            <el-radio label="C" v-if="question.optionC">{{ question.optionC }}</el-radio>
            <el-radio label="D" v-if="question.optionD">{{ question.optionD }}</el-radio>
          </el-radio-group>
        </div>
      </el-form>
      <el-empty v-else description="暂无题目" />

      <div class="exam-actions">
        <el-button type="primary" @click="handleSubmit" :disabled="submitting">
          {{ submitting ? '提交中...' : '提交试卷' }}
        </el-button>
      </div>
    </el-card>
  </div>
</template>

<script>
import { getExamById, startExam, submitExam, getQuestionsByExam } from '../api/exam'
import { mapState } from 'vuex'

export default {
  name: 'TakeExam',
  data() {
    return {
      exam: null,
      questions: [],
      answers: {},
      submission: null,
      timer: null,
      timerInterval: null,
      submitting: false
    }
  },
  computed: {
    ...mapState(['userInfo'])
  },
  mounted() {
    this.loadExam()
  },
  beforeUnmount() {
    if (this.timerInterval) {
      clearInterval(this.timerInterval)
    }
  },
  methods: {
    async loadExam() {
      try {
        const examId = parseInt(this.$route.params.id)
        this.exam = await getExamById(examId)
        if (this.exam) {
          this.questions = await getQuestionsByExam(examId)
          await this.startExam()
        }
      } catch (error) {
        this.$message.error('加载考试失败')
      }
    },
    async startExam() {
      if (!this.userInfo || !this.userInfo.userId) {
        this.$message.error('用户信息不存在，请重新登录')
        this.$router.push('/login')
        return
      }
      try {
        this.submission = await startExam(this.exam.id, {
          studentId: this.userInfo.userId
        })
        this.startTimer()
      } catch (error) {
        this.$message.error('开始考试失败')
      }
    },
    startTimer() {
      const duration = this.exam.duration * 60 // 转换为秒
      this.timer = duration
      this.timerInterval = setInterval(() => {
        this.timer--
        if (this.timer <= 0) {
          clearInterval(this.timerInterval)
          this.$message.warning('考试时间到，自动提交')
          this.handleSubmit()
        }
      }, 1000)
    },
    formatTime(seconds) {
      const mins = Math.floor(seconds / 60)
      const secs = seconds % 60
      return `${mins}:${secs.toString().padStart(2, '0')}`
    },
    async handleSubmit() {
      try {
        await this.$confirm('确定提交试卷吗？提交后无法修改', '提示', {
          confirmButtonText: '确定',
          cancelButtonText: '取消',
          type: 'warning'
        })
        
        this.submitting = true
        if (this.timerInterval) {
          clearInterval(this.timerInterval)
        }
        
        await submitExam(this.submission.id, {
          answers: this.answers
        })
        
        this.$message.success('提交成功')
        this.$router.push('/my-courses')
      } catch (error) {
        if (error !== 'cancel') {
          this.$message.error('提交失败')
        }
        this.submitting = false
      }
    }
  }
}
</script>

<style scoped>
.take-exam {
  padding: 20px;
}

.exam-header {
  margin-bottom: 20px;
}

.exam-info {
  display: flex;
  gap: 20px;
  margin-top: 10px;
  color: #666;
}

.question-item {
  margin: 30px 0;
  padding: 20px;
  background: #f9f9f9;
  border-radius: 4px;
}

.exam-actions {
  margin-top: 30px;
  text-align: center;
}
</style>

