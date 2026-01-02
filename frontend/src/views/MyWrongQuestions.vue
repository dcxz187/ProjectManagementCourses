<template>
  <div class="my-wrong-questions">
    <h1>我的错题集</h1>
    <el-table :data="wrongQuestions" style="width: 100%">
      <el-table-column prop="question" label="题目"></el-table-column>
      <el-table-column prop="studentAnswer" label="我的答案"></el-table-column>
      <el-table-column prop="correctAnswer" label="正确答案"></el-table-column>
      <el-table-column prop="explanation" label="解析"></el-table-column>
      <el-table-column prop="createTime" label="添加时间">
        <template #default="scope">
          {{ new Date(scope.row.createTime).toLocaleString() }}
        </template>
      </el-table-column>
      <el-table-column label="操作">
        <template #default="scope">
          <el-button size="small" type="danger" @click="deleteWrongQuestion(scope.row.id)">删除</el-button>
        </template>
      </el-table-column>
    </el-table>
  </div>
</template>

<script>
import { getWrongQuestionsByStudent, deleteWrongQuestion } from '../api/wrongQuestion'
import { mapState } from 'vuex'

export default {
  name: 'MyWrongQuestions',
  data() {
    return {
      wrongQuestions: []
    }
  },
  computed: {
    ...mapState(['userInfo'])
  },
  mounted() {
    this.loadWrongQuestions()
  },
  methods: {
    async loadWrongQuestions() {
      if (!this.userInfo || !this.userInfo.userId) {
        this.$message.error('用户信息不存在，请重新登录')
        this.$router.push('/login')
        return
      }
      try {
        this.wrongQuestions = await getWrongQuestionsByStudent(this.userInfo.userId)
      } catch (error) {
        this.$message.error('加载错题失败')
      }
    },
    async deleteWrongQuestion(id) {
      try {
        await this.$confirm('确定删除该错题吗？', '提示', {
          confirmButtonText: '确定',
          cancelButtonText: '取消',
          type: 'warning'
        })
        await deleteWrongQuestion(id)
        this.$message.success('删除成功')
        this.loadWrongQuestions()
      } catch (error) {
        if (error !== 'cancel') {
          this.$message.error('删除失败')
        }
      }
    }
  }
}
</script>

<style scoped>
.my-wrong-questions {
  padding: 20px;
}
</style>

