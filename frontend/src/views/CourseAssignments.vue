<template>
  <div class="course-assignments">
    <div class="header">
      <h1>作业管理</h1>
      <el-button v-if="userInfo && userInfo.role === 'TEACHER'" @click="showCreateDialog = true" type="primary">
        创建作业
      </el-button>
    </div>

    <el-table :data="assignments" style="width: 100%">
      <el-table-column prop="title" label="作业标题"></el-table-column>
      <el-table-column prop="deadline" label="截止时间">
        <template #default="scope">
          {{ scope.row.deadline ? new Date(scope.row.deadline).toLocaleString() : '无' }}
        </template>
      </el-table-column>
      <el-table-column label="操作">
        <template #default="scope">
          <el-button size="small" @click="viewAssignment(scope.row)">查看</el-button>
          <el-button v-if="userInfo && userInfo.role === 'TEACHER'" size="small" @click="viewSubmissions(scope.row)">查看提交</el-button>
          <el-button v-if="userInfo && userInfo.role === 'STUDENT'" size="small" type="primary" @click="submitAssignment(scope.row)">提交作业</el-button>
        </template>
      </el-table-column>
    </el-table>

    <el-dialog v-model="showCreateDialog" title="创建作业" width="600px">
      <el-form :model="assignmentForm" label-width="100px">
        <el-form-item label="作业标题">
          <el-input v-model="assignmentForm.title"></el-input>
        </el-form-item>
        <el-form-item label="作业描述">
          <el-input v-model="assignmentForm.description" type="textarea" :rows="4"></el-input>
        </el-form-item>
        <el-form-item label="截止时间">
          <el-date-picker v-model="assignmentForm.deadline" type="datetime" format="YYYY-MM-DD HH:mm:ss"></el-date-picker>
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="showCreateDialog = false">取消</el-button>
        <el-button type="primary" @click="handleCreateAssignment">创建</el-button>
      </template>
    </el-dialog>

    <el-dialog v-model="showSubmitDialog" title="提交作业" width="600px">
      <el-form :model="submitForm" label-width="100px">
        <el-form-item label="作业内容">
          <el-input v-model="submitForm.content" type="textarea" :rows="6"></el-input>
        </el-form-item>
        <el-form-item label="上传文件">
          <el-upload :action="uploadUrl" :on-success="handleUploadSuccess">
            <el-button>选择文件</el-button>
          </el-upload>
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="showSubmitDialog = false">取消</el-button>
        <el-button type="primary" @click="handleSubmit">提交</el-button>
      </template>
    </el-dialog>

    <el-dialog v-model="showSubmissionsDialog" title="作业提交列表" width="800px">
      <el-table :data="submissions">
        <el-table-column prop="student.realName" label="学生"></el-table-column>
        <el-table-column prop="submitTime" label="提交时间">
          <template #default="scope">
            {{ scope.row.submitTime ? new Date(scope.row.submitTime).toLocaleString() : '' }}
          </template>
        </el-table-column>
        <el-table-column prop="score" label="分数"></el-table-column>
        <el-table-column prop="status" label="状态"></el-table-column>
        <el-table-column label="操作">
          <template #default="scope">
            <el-button size="small" @click="gradeSubmission(scope.row)">批改</el-button>
          </template>
        </el-table-column>
      </el-table>
    </el-dialog>

    <el-dialog v-model="showGradeDialog" title="批改作业" width="600px">
      <el-form :model="gradeForm" label-width="100px">
        <el-form-item label="分数">
          <el-input-number v-model="gradeForm.score" :min="0" :max="100"></el-input-number>
        </el-form-item>
        <el-form-item label="评语">
          <el-input v-model="gradeForm.comment" type="textarea" :rows="4"></el-input>
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="showGradeDialog = false">取消</el-button>
        <el-button type="primary" @click="handleGrade">确定</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script>
import { getAssignmentsByCourse, createAssignment, submitAssignment, getSubmissionsByAssignment, gradeSubmission } from '../api/assignment'
import { uploadFile } from '../api/file'
import { mapState } from 'vuex'

export default {
  name: 'CourseAssignments',
  data() {
    return {
      assignments: [],
      submissions: [],
      showCreateDialog: false,
      showSubmitDialog: false,
      showSubmissionsDialog: false,
      showGradeDialog: false,
      assignmentForm: {
        title: '',
        description: '',
        deadline: null
      },
      submitForm: {
        content: '',
        fileUrl: ''
      },
      gradeForm: {
        score: 0,
        comment: ''
      },
      currentAssignment: null,
      currentSubmission: null,
      uploadUrl: '/api/files/upload'
    }
  },
  computed: {
    ...mapState(['userInfo'])
  },
  mounted() {
    this.loadAssignments()
  },
  methods: {
    async loadAssignments() {
      try {
        this.assignments = await getAssignmentsByCourse(this.$route.params.id)
      } catch (error) {
        this.$message.error('加载作业失败')
      }
    },
    async handleCreateAssignment() {
      try {
        await createAssignment({
          courseId: this.$route.params.id,
          ...this.assignmentForm
        })
        this.$message.success('创建成功')
        this.showCreateDialog = false
        this.loadAssignments()
      } catch (error) {
        this.$message.error('创建失败')
      }
    },
    viewAssignment(assignment) {
      this.$alert(assignment.description, assignment.title, {
        confirmButtonText: '确定'
      })
    },
    submitAssignment(assignment) {
      this.currentAssignment = assignment
      this.showSubmitDialog = true
    },
    handleUploadSuccess(response) {
      this.submitForm.fileUrl = response.fileUrl
    },
    async handleSubmit() {
      if (!this.userInfo || !this.userInfo.userId) {
        this.$message.error('用户信息不存在，请重新登录')
        this.$router.push('/login')
        return
      }
      try {
        await submitAssignment(this.currentAssignment.id, {
          studentId: this.userInfo.userId,
          ...this.submitForm
        })
        this.$message.success('提交成功')
        this.showSubmitDialog = false
        this.submitForm = { content: '', fileUrl: '' }
      } catch (error) {
        this.$message.error('提交失败')
      }
    },
    async viewSubmissions(assignment) {
      try {
        this.currentAssignment = assignment
        const result = await getSubmissionsByAssignment(assignment.id)
        this.submissions = result || []
        this.showSubmissionsDialog = true
      } catch (error) {
        console.error('加载提交失败:', error)
        this.$message.error('加载提交失败: ' + (error.response?.data?.message || error.message || '未知错误'))
        // 即使加载失败，也显示对话框（可能为空列表）
        this.showSubmissionsDialog = true
      }
    },
    gradeSubmission(submission) {
      this.currentSubmission = submission
      this.gradeForm.score = submission.score || 0
      this.gradeForm.comment = submission.comment || ''
      this.showGradeDialog = true
    },
    async handleGrade() {
      try {
        await gradeSubmission(this.currentSubmission.id, this.gradeForm)
        this.$message.success('批改成功')
        this.showGradeDialog = false
        // 延迟一下再重新加载，确保数据已保存
        setTimeout(() => {
          this.viewSubmissions(this.currentAssignment)
        }, 300)
      } catch (error) {
        this.$message.error('批改失败')
      }
    }
  }
}
</script>

<style scoped>
.course-assignments {
  padding: 20px;
}

.header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
}
</style>

