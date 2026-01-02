<template>
  <div class="course-questions">
    <div class="header">
      <h1>在线提问</h1>
      <el-button v-if="userInfo && userInfo.role === 'STUDENT'" @click="showAskDialog = true" type="primary">
        提问
      </el-button>
    </div>

    <el-tabs v-model="activeTab">
      <el-tab-pane label="全部问题" name="all">
        <el-table :data="questions" style="width: 100%">
          <el-table-column prop="title" label="问题标题"></el-table-column>
          <el-table-column prop="student.realName" label="提问者"></el-table-column>
          <el-table-column prop="status" label="状态">
            <template #default="scope">
              <el-tag :type="scope.row.status === 'ANSWERED' ? 'success' : 'warning'">
                {{ scope.row.status === 'ANSWERED' ? '已回答' : '待回答' }}
              </el-tag>
            </template>
          </el-table-column>
          <el-table-column prop="createTime" label="提问时间">
            <template #default="scope">
              {{ new Date(scope.row.createTime).toLocaleString() }}
            </template>
          </el-table-column>
          <el-table-column label="操作">
            <template #default="scope">
              <el-button size="small" @click="viewQuestion(scope.row)">查看</el-button>
              <el-button v-if="userInfo && userInfo.role === 'TEACHER' && scope.row.status === 'PENDING'" 
                         size="small" type="primary" @click="answerQuestion(scope.row)">回答</el-button>
            </template>
          </el-table-column>
        </el-table>
      </el-tab-pane>
      <el-tab-pane v-if="userInfo && userInfo.role === 'TEACHER'" label="待回答" name="pending">
        <el-table :data="pendingQuestions" style="width: 100%">
          <el-table-column prop="title" label="问题标题"></el-table-column>
          <el-table-column prop="student.realName" label="提问者"></el-table-column>
          <el-table-column label="操作">
            <template #default="scope">
              <el-button size="small" @click="answerQuestion(scope.row)">回答</el-button>
            </template>
          </el-table-column>
        </el-table>
      </el-tab-pane>
    </el-tabs>

    <el-dialog v-model="showAskDialog" title="提问" width="600px">
      <el-form :model="questionForm" label-width="100px">
        <el-form-item label="问题标题">
          <el-input v-model="questionForm.title"></el-input>
        </el-form-item>
        <el-form-item label="问题内容">
          <el-input v-model="questionForm.content" type="textarea" :rows="6"></el-input>
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="showAskDialog = false">取消</el-button>
        <el-button type="primary" @click="handleAsk">提交</el-button>
      </template>
    </el-dialog>

    <el-dialog v-model="showAnswerDialog" title="回答问题" width="600px">
      <div v-if="currentQuestion">
        <h3>{{ currentQuestion.title }}</h3>
        <p>{{ currentQuestion.content }}</p>
      </div>
      <el-form :model="answerForm" label-width="100px" style="margin-top: 20px">
        <el-form-item label="回答">
          <el-input v-model="answerForm.answer" type="textarea" :rows="6"></el-input>
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="showAnswerDialog = false">取消</el-button>
        <el-button type="primary" @click="handleAnswer">提交</el-button>
      </template>
    </el-dialog>

    <el-dialog v-model="showViewDialog" title="问题详情" width="600px">
      <div v-if="currentQuestion">
        <h3>{{ currentQuestion.title }}</h3>
        <p><strong>提问者：</strong>{{ currentQuestion.student?.realName }}</p>
        <p><strong>问题内容：</strong></p>
        <p>{{ currentQuestion.content }}</p>
        <div v-if="currentQuestion.answer" style="margin-top: 20px">
          <p><strong>回答：</strong></p>
          <p>{{ currentQuestion.answer }}</p>
          <p><strong>回答者：</strong>{{ currentQuestion.teacher?.realName }}</p>
        </div>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import { getQuestionsByCourse, getPendingQuestions, askQuestion, answerQuestion } from '../api/question'
import { mapState } from 'vuex'

export default {
  name: 'CourseQuestions',
  data() {
    return {
      questions: [],
      pendingQuestions: [],
      activeTab: 'all',
      showAskDialog: false,
      showAnswerDialog: false,
      showViewDialog: false,
      questionForm: {
        title: '',
        content: ''
      },
      answerForm: {
        answer: ''
      },
      currentQuestion: null
    }
  },
  computed: {
    ...mapState(['userInfo'])
  },
  mounted() {
    this.loadQuestions()
    if (this.userInfo && this.userInfo.role === 'TEACHER') {
      this.loadPendingQuestions()
    }
  },
  methods: {
    async loadQuestions() {
      try {
        this.questions = await getQuestionsByCourse(this.$route.params.id)
      } catch (error) {
        this.$message.error('加载问题失败')
      }
    },
    async loadPendingQuestions() {
      try {
        this.pendingQuestions = await getPendingQuestions(this.$route.params.id)
      } catch (error) {
        this.$message.error('加载待回答问题失败')
      }
    },
    async handleAsk() {
      if (!this.userInfo || !this.userInfo.userId) {
        this.$message.error('用户信息不存在，请重新登录')
        this.$router.push('/login')
        return
      }
      try {
        await askQuestion({
          courseId: this.$route.params.id,
          studentId: this.userInfo.userId,
          ...this.questionForm
        })
        this.$message.success('提问成功')
        this.showAskDialog = false
        this.questionForm = { title: '', content: '' }
        this.loadQuestions()
      } catch (error) {
        this.$message.error('提问失败')
      }
    },
    answerQuestion(question) {
      this.currentQuestion = question
      this.showAnswerDialog = true
    },
    async handleAnswer() {
      if (!this.userInfo || !this.userInfo.userId) {
        this.$message.error('用户信息不存在，请重新登录')
        this.$router.push('/login')
        return
      }
      try {
        await answerQuestion(this.currentQuestion.id, {
          teacherId: this.userInfo.userId,
          ...this.answerForm
        })
        this.$message.success('回答成功')
        this.showAnswerDialog = false
        this.answerForm = { answer: '' }
        this.loadQuestions()
        this.loadPendingQuestions()
      } catch (error) {
        this.$message.error('回答失败')
      }
    },
    viewQuestion(question) {
      this.currentQuestion = question
      this.showViewDialog = true
    }
  }
}
</script>

<style scoped>
.course-questions {
  padding: 20px;
}

.header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
}
</style>

