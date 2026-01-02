<template>
  <div class="my-notes">
    <div class="header">
      <h1>我的笔记</h1>
      <el-button @click="showCreateDialog = true" type="primary">新建笔记</el-button>
    </div>

    <el-tabs v-model="activeTab">
      <el-tab-pane label="全部笔记" name="all">
        <el-table :data="notes" style="width: 100%">
          <el-table-column prop="title" label="笔记标题"></el-table-column>
          <el-table-column prop="course.title" label="所属课程"></el-table-column>
          <el-table-column prop="createTime" label="创建时间">
            <template #default="scope">
              {{ new Date(scope.row.createTime).toLocaleString() }}
            </template>
          </el-table-column>
          <el-table-column label="操作">
            <template #default="scope">
              <el-button size="small" @click="viewNote(scope.row)">查看</el-button>
              <el-button size="small" @click="editNote(scope.row)">编辑</el-button>
              <el-button size="small" type="danger" @click="deleteNote(scope.row.id)">删除</el-button>
            </template>
          </el-table-column>
        </el-table>
      </el-tab-pane>
    </el-tabs>

    <el-dialog v-model="showCreateDialog" title="新建笔记" width="600px">
      <el-form :model="noteForm" label-width="100px">
        <el-form-item label="笔记标题">
          <el-input v-model="noteForm.title"></el-input>
        </el-form-item>
        <el-form-item label="笔记内容">
          <el-input v-model="noteForm.content" type="textarea" :rows="8"></el-input>
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="showCreateDialog = false">取消</el-button>
        <el-button type="primary" @click="handleCreate">保存</el-button>
      </template>
    </el-dialog>

    <el-dialog v-model="showViewDialog" title="笔记详情" width="600px">
      <div v-if="currentNote">
        <h3>{{ currentNote.title }}</h3>
        <p style="color: #999; margin: 10px 0">
          {{ currentNote.course?.title }} | {{ new Date(currentNote.createTime).toLocaleString() }}
        </p>
        <div style="margin-top: 20px; white-space: pre-wrap; line-height: 1.8;">
          {{ currentNote.content }}
        </div>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import { getNotesByStudent, createNote, updateNote, deleteNote } from '../api/note'
import { mapState } from 'vuex'

export default {
  name: 'MyNotes',
  data() {
    return {
      notes: [],
      activeTab: 'all',
      showCreateDialog: false,
      showViewDialog: false,
      noteForm: {
        title: '',
        content: ''
      },
      currentNote: null,
      isEdit: false
    }
  },
  computed: {
    ...mapState(['userInfo'])
  },
  mounted() {
    this.loadNotes()
  },
  methods: {
    async loadNotes() {
      if (!this.userInfo || !this.userInfo.userId) {
        this.$message.error('用户信息不存在，请重新登录')
        this.$router.push('/login')
        return
      }
      try {
        this.notes = await getNotesByStudent(this.userInfo.userId)
      } catch (error) {
        this.$message.error('加载笔记失败')
      }
    },
    async handleCreate() {
      try {
        if (this.isEdit) {
          await updateNote(this.currentNote.id, this.noteForm)
          this.$message.success('更新成功')
        } else {
          if (!this.userInfo || !this.userInfo.userId) {
            this.$message.error('用户信息不存在，请重新登录')
            this.$router.push('/login')
            return
          }
          await createNote(this.noteForm, this.userInfo.userId)
          this.$message.success('创建成功')
        }
        this.showCreateDialog = false
        this.noteForm = { title: '', content: '' }
        this.isEdit = false
        this.loadNotes()
      } catch (error) {
        this.$message.error('操作失败')
      }
    },
    viewNote(note) {
      this.currentNote = note
      this.showViewDialog = true
    },
    editNote(note) {
      this.currentNote = note
      this.noteForm = { title: note.title, content: note.content }
      this.isEdit = true
      this.showCreateDialog = true
    },
    async deleteNote(id) {
      try {
        await this.$confirm('确定删除该笔记吗？', '提示', {
          confirmButtonText: '确定',
          cancelButtonText: '取消',
          type: 'warning'
        })
        await deleteNote(id)
        this.$message.success('删除成功')
        this.loadNotes()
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
.my-notes {
  padding: 20px;
}

.header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
}
</style>

