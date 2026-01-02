<template>
  <div class="course-exams">
    <div class="header">
      <h1>考试管理</h1>
      <el-button v-if="userInfo && userInfo.role === 'TEACHER'" @click="showCreateDialog = true" type="primary">
        创建考试
      </el-button>
    </div>

    <el-table :data="exams" style="width: 100%">
      <el-table-column prop="title" label="考试标题"></el-table-column>
      <el-table-column prop="duration" label="时长（分钟）"></el-table-column>
      <el-table-column prop="totalScore" label="总分"></el-table-column>
      <el-table-column prop="startTime" label="开始时间">
        <template #default="scope">
          {{ scope.row.startTime ? new Date(scope.row.startTime).toLocaleString() : '' }}
        </template>
      </el-table-column>
      <el-table-column label="操作">
        <template #default="scope">
          <el-button v-if="userInfo && userInfo.role === 'TEACHER'" size="small" @click="manageQuestions(scope.row)">管理题目</el-button>
          <el-button v-if="userInfo && userInfo.role === 'TEACHER'" size="small" @click="viewSubmissions(scope.row)">查看提交</el-button>
          <el-button v-if="userInfo && userInfo.role === 'STUDENT'" size="small" type="primary" @click="takeExam(scope.row)">参加考试</el-button>
        </template>
      </el-table-column>
    </el-table>

    <el-dialog v-model="showCreateDialog" title="创建考试" width="600px">
      <el-form :model="examForm" label-width="100px">
        <el-form-item label="考试标题">
          <el-input v-model="examForm.title"></el-input>
        </el-form-item>
        <el-form-item label="考试描述">
          <el-input v-model="examForm.description" type="textarea" :rows="4"></el-input>
        </el-form-item>
        <el-form-item label="时长（分钟）">
          <el-input-number v-model="examForm.duration" :min="1"></el-input-number>
        </el-form-item>
        <el-form-item label="总分">
          <el-input-number v-model="examForm.totalScore" :min="1"></el-input-number>
        </el-form-item>
        <el-form-item label="开始时间">
          <el-date-picker v-model="examForm.startTime" type="datetime"></el-date-picker>
        </el-form-item>
        <el-form-item label="结束时间">
          <el-date-picker v-model="examForm.endTime" type="datetime"></el-date-picker>
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="showCreateDialog = false">取消</el-button>
        <el-button type="primary" @click="handleCreate">创建</el-button>
      </template>
    </el-dialog>

    <el-dialog v-model="showQuestionsDialog" title="管理题目" width="800px">
      <el-button @click="showAddQuestionDialog = true" type="primary" size="small">添加题目</el-button>
      <el-table :data="questions" style="width: 100%; margin-top: 10px">
        <el-table-column prop="question" label="题目"></el-table-column>
        <el-table-column prop="score" label="分值"></el-table-column>
        <el-table-column label="操作">
          <template #default="scope">
            <el-button size="small" @click="editQuestion(scope.row)">编辑</el-button>
            <el-button size="small" type="danger" @click="deleteQuestion(scope.row.id)">删除</el-button>
          </template>
        </el-table-column>
      </el-table>
    </el-dialog>

    <el-dialog v-model="showAddQuestionDialog" title="添加题目" width="600px">
      <el-form :model="questionForm" label-width="100px">
        <el-form-item label="题目">
          <el-input v-model="questionForm.question"></el-input>
        </el-form-item>
        <el-form-item label="选项A">
          <el-input v-model="questionForm.optionA"></el-input>
        </el-form-item>
        <el-form-item label="选项B">
          <el-input v-model="questionForm.optionB"></el-input>
        </el-form-item>
        <el-form-item label="选项C">
          <el-input v-model="questionForm.optionC"></el-input>
        </el-form-item>
        <el-form-item label="选项D">
          <el-input v-model="questionForm.optionD"></el-input>
        </el-form-item>
        <el-form-item label="正确答案">
          <el-select v-model="questionForm.correctAnswer">
            <el-option label="A" value="A"></el-option>
            <el-option label="B" value="B"></el-option>
            <el-option label="C" value="C"></el-option>
            <el-option label="D" value="D"></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="分值">
          <el-input-number v-model="questionForm.score" :min="1"></el-input-number>
        </el-form-item>
        <el-form-item label="顺序">
          <el-input-number v-model="questionForm.orderIndex" :min="1"></el-input-number>
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="showAddQuestionDialog = false">取消</el-button>
        <el-button type="primary" @click="handleAddQuestion">确定</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script>
import { getExamsByCourse, createExam, addExamQuestion, getQuestionsByExam } from '../api/exam'
import { mapState } from 'vuex'

export default {
  name: 'CourseExams',
  data() {
    return {
      exams: [],
      questions: [],
      showCreateDialog: false,
      showQuestionsDialog: false,
      showAddQuestionDialog: false,
      examForm: {
        title: '',
        description: '',
        duration: 60,
        totalScore: 100,
        startTime: null,
        endTime: null
      },
      questionForm: {
        question: '',
        optionA: '',
        optionB: '',
        optionC: '',
        optionD: '',
        correctAnswer: 'A',
        score: 10,
        orderIndex: 1
      },
      currentExam: null
    }
  },
  computed: {
    ...mapState(['userInfo'])
  },
  mounted() {
    this.courseId = this.$route.params.id
    this.loadExams()
  },
  methods: {
    async loadExams() {
      try {
        this.exams = await getExamsByCourse(this.courseId)
      } catch (error) {
        this.$message.error('加载考试失败')
      }
    },
    async handleCreate() {
      try {
        await createExam({
          courseId: this.courseId,
          ...this.examForm
        })
        this.$message.success('创建成功')
        this.showCreateDialog = false
        this.loadExams()
      } catch (error) {
        this.$message.error('创建失败')
      }
    },
    async manageQuestions(exam) {
      this.currentExam = exam
      try {
        this.questions = await getQuestionsByExam(exam.id)
        this.showQuestionsDialog = true
      } catch (error) {
        this.$message.error('加载题目失败')
      }
    },
    async handleAddQuestion() {
      try {
        await addExamQuestion(this.currentExam.id, this.questionForm)
        this.$message.success('添加成功')
        this.showAddQuestionDialog = false
        this.manageQuestions(this.currentExam)
      } catch (error) {
        this.$message.error('添加失败')
      }
    },
    editQuestion(question) {
      this.questionForm = { ...question }
      this.showAddQuestionDialog = true
    },
    deleteQuestion(id) {
      this.$message.info('删除功能待实现')
    },
    viewSubmissions(exam) {
      this.$router.push(`/exam/${exam.id}/submissions`)
    },
    takeExam(exam) {
      this.$router.push(`/exam/${exam.id}/take`)
    }
  }
}
</script>

<style scoped>
.course-exams {
  padding: 20px;
}

.header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
}
</style>

