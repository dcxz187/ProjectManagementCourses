<template>
  <div class="admin-notices">
    <div class="header">
      <h1>公告管理</h1>
      <el-button @click="showCreateDialog = true" type="primary">发布公告</el-button>
    </div>

    <el-table :data="notices" style="width: 100%">
      <el-table-column prop="title" label="公告标题"></el-table-column>
      <el-table-column prop="publisher.realName" label="发布人"></el-table-column>
      <el-table-column prop="createTime" label="发布时间">
        <template #default="scope">
          {{ new Date(scope.row.createTime).toLocaleString() }}
        </template>
      </el-table-column>
      <el-table-column label="操作">
        <template #default="scope">
          <el-button size="small" @click="viewNotice(scope.row)">查看</el-button>
          <el-button size="small" @click="editNotice(scope.row)">编辑</el-button>
          <el-button size="small" type="danger" @click="deleteNotice(scope.row.id)">删除</el-button>
        </template>
      </el-table-column>
    </el-table>

    <el-dialog v-model="showCreateDialog" title="发布公告" width="600px">
      <el-form :model="noticeForm" label-width="100px">
        <el-form-item label="公告标题">
          <el-input v-model="noticeForm.title"></el-input>
        </el-form-item>
        <el-form-item label="公告内容">
          <el-input v-model="noticeForm.content" type="textarea" :rows="6"></el-input>
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="showCreateDialog = false">取消</el-button>
        <el-button type="primary" @click="handleCreate">发布</el-button>
      </template>
    </el-dialog>

    <el-dialog v-model="showViewDialog" title="公告详情" width="600px">
      <div v-if="currentNotice">
        <h3>{{ currentNotice.title }}</h3>
        <p style="color: #999; margin: 10px 0">
          {{ currentNotice.publisher?.realName }} | {{ new Date(currentNotice.createTime).toLocaleString() }}
        </p>
        <div style="margin-top: 20px; white-space: pre-wrap; line-height: 1.8;">
          {{ currentNotice.content }}
        </div>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import { getNotices, createNotice, updateNotice, deleteNotice } from '../api/notice'
import { mapState } from 'vuex'

export default {
  name: 'AdminNotices',
  data() {
    return {
      notices: [],
      showCreateDialog: false,
      showViewDialog: false,
      noticeForm: {
        title: '',
        content: ''
      },
      currentNotice: null,
      isEdit: false
    }
  },
  computed: {
    ...mapState(['userInfo'])
  },
  mounted() {
    this.loadNotices()
  },
  methods: {
    async loadNotices() {
      try {
        this.notices = await getNotices()
      } catch (error) {
        this.$message.error('加载公告失败')
      }
    },
    async handleCreate() {
      try {
        if (this.isEdit) {
          await updateNotice(this.currentNotice.id, this.noticeForm)
          this.$message.success('更新成功')
        } else {
          if (!this.userInfo || !this.userInfo.userId) {
            this.$message.error('用户信息不存在，请重新登录')
            this.$router.push('/login')
            return
          }
          await createNotice({
            publisherId: this.userInfo.userId,
            ...this.noticeForm
          })
          this.$message.success('发布成功')
        }
        this.showCreateDialog = false
        this.noticeForm = { title: '', content: '' }
        this.isEdit = false
        this.loadNotices()
      } catch (error) {
        this.$message.error('操作失败')
      }
    },
    viewNotice(notice) {
      this.currentNotice = notice
      this.showViewDialog = true
    },
    editNotice(notice) {
      this.currentNotice = notice
      this.noticeForm = { title: notice.title, content: notice.content }
      this.isEdit = true
      this.showCreateDialog = true
    },
    async deleteNotice(id) {
      try {
        await this.$confirm('确定删除该公告吗？', '提示', {
          confirmButtonText: '确定',
          cancelButtonText: '取消',
          type: 'warning'
        })
        await deleteNotice(id)
        this.$message.success('删除成功')
        this.loadNotices()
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
.admin-notices {
  padding: 20px;
}

.header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
}
</style>

