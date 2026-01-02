<template>
  <div class="course-discussions">
    <div class="header">
      <h1>讨论区</h1>
      <el-button @click="showCreateDialog = true" type="primary">发起讨论</el-button>
    </div>

    <el-table :data="discussions" style="width: 100%">
      <el-table-column prop="title" label="讨论标题"></el-table-column>
      <el-table-column prop="user.realName" label="发起人"></el-table-column>
      <el-table-column prop="replyCount" label="回复数"></el-table-column>
      <el-table-column prop="createTime" label="发布时间">
        <template #default="scope">
          {{ new Date(scope.row.createTime).toLocaleString() }}
        </template>
      </el-table-column>
      <el-table-column label="操作">
        <template #default="scope">
          <el-button size="small" @click="viewDiscussion(scope.row)">查看</el-button>
        </template>
      </el-table-column>
    </el-table>

    <el-dialog v-model="showCreateDialog" title="发起讨论" width="600px">
      <el-form :model="discussionForm" label-width="100px">
        <el-form-item label="讨论标题">
          <el-input v-model="discussionForm.title"></el-input>
        </el-form-item>
        <el-form-item label="讨论内容">
          <el-input v-model="discussionForm.content" type="textarea" :rows="6"></el-input>
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="showCreateDialog = false">取消</el-button>
        <el-button type="primary" @click="handleCreate">发布</el-button>
      </template>
    </el-dialog>

    <el-dialog v-model="showViewDialog" title="讨论详情" width="800px">
      <div v-if="currentDiscussion">
        <h2>{{ currentDiscussion.title }}</h2>
        <p><strong>发起人：</strong>{{ currentDiscussion.user?.realName }}</p>
        <p><strong>发布时间：</strong>{{ new Date(currentDiscussion.createTime).toLocaleString() }}</p>
        <div style="margin: 20px 0; padding: 15px; background: #f5f5f5; border-radius: 4px;">
          {{ currentDiscussion.content }}
        </div>
        
        <h3>回复 ({{ replies.length }})</h3>
        <div v-for="reply in replies" :key="reply.id" style="margin: 10px 0; padding: 10px; border-left: 3px solid #409eff;">
          <p><strong>{{ reply.user?.realName }}</strong> 
            <span style="color: #999; font-size: 12px; margin-left: 10px">
              {{ new Date(reply.createTime).toLocaleString() }}
            </span>
          </p>
          <p>{{ reply.content }}</p>
        </div>

        <el-divider />
        <el-form :model="replyForm" style="margin-top: 20px">
          <el-form-item label="回复">
            <el-input v-model="replyForm.content" type="textarea" :rows="3"></el-input>
          </el-form-item>
          <el-form-item>
            <el-button type="primary" @click="handleReply">回复</el-button>
          </el-form-item>
        </el-form>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import { getDiscussionsByCourse, createDiscussion, replyDiscussion, getRepliesByDiscussion } from '../api/discussion'
import { mapState } from 'vuex'

export default {
  name: 'CourseDiscussions',
  data() {
    return {
      discussions: [],
      replies: [],
      showCreateDialog: false,
      showViewDialog: false,
      discussionForm: {
        title: '',
        content: ''
      },
      replyForm: {
        content: ''
      },
      currentDiscussion: null
    }
  },
  computed: {
    ...mapState(['userInfo'])
  },
  mounted() {
    this.loadDiscussions()
  },
  methods: {
    async loadDiscussions() {
      try {
        this.discussions = await getDiscussionsByCourse(this.$route.params.id)
      } catch (error) {
        this.$message.error('加载讨论失败')
      }
    },
    async handleCreate() {
      if (!this.userInfo || !this.userInfo.userId) {
        this.$message.error('用户信息不存在，请重新登录')
        this.$router.push('/login')
        return
      }
      try {
        await createDiscussion({
          courseId: this.$route.params.id,
          userId: this.userInfo.userId,
          ...this.discussionForm
        })
        this.$message.success('发布成功')
        this.showCreateDialog = false
        this.discussionForm = { title: '', content: '' }
        this.loadDiscussions()
      } catch (error) {
        this.$message.error('发布失败')
      }
    },
    async viewDiscussion(discussion) {
      this.currentDiscussion = discussion
      try {
        this.replies = await getRepliesByDiscussion(discussion.id)
        this.showViewDialog = true
      } catch (error) {
        this.$message.error('加载回复失败')
      }
    },
    async handleReply() {
      if (!this.userInfo || !this.userInfo.userId) {
        this.$message.error('用户信息不存在，请重新登录')
        this.$router.push('/login')
        return
      }
      try {
        await replyDiscussion(this.currentDiscussion.id, {
          userId: this.userInfo.userId,
          ...this.replyForm
        })
        this.$message.success('回复成功')
        this.replyForm = { content: '' }
        this.viewDiscussion(this.currentDiscussion)
        this.loadDiscussions()
      } catch (error) {
        this.$message.error('回复失败')
      }
    }
  }
}
</script>

<style scoped>
.course-discussions {
  padding: 20px;
}

.header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
}
</style>

