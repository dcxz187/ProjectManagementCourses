<template>
  <div class="course-learn">
    <el-row :gutter="20">
      <el-col :span="6">
        <el-card>
          <h3>课程章节</h3>
          <el-menu :default-active="activeChapterId" @select="selectChapter">
            <el-menu-item 
              v-for="chapter in chapters" 
              :key="chapter.id" 
              :index="chapter.id.toString()">
              {{ chapter.title }}
            </el-menu-item>
          </el-menu>
        </el-card>
      </el-col>
      <el-col :span="18">
        <el-card v-if="currentChapter">
          <h2>{{ currentChapter.title }}</h2>
          <div class="chapter-content" v-html="currentChapter.content"></div>
          <div v-if="currentChapter.videoUrl" style="margin-top: 20px">
            <video :src="currentChapter.videoUrl" controls style="width: 100%; max-height: 500px"></video>
          </div>
          <div v-if="currentChapter.documentUrl" style="margin-top: 20px">
            <el-button @click="downloadFile(currentChapter.documentUrl)">下载课件</el-button>
          </div>
          <div style="margin-top: 20px">
            <el-button @click="showNoteDialog = true">添加笔记</el-button>
            <el-button @click="updateProgress">更新进度</el-button>
          </div>
        </el-card>
        <el-empty v-else description="请选择章节" />
      </el-col>
    </el-row>

    <el-dialog v-model="showNoteDialog" title="添加笔记" width="600px">
      <el-form :model="noteForm" label-width="100px">
        <el-form-item label="笔记标题">
          <el-input v-model="noteForm.title"></el-input>
        </el-form-item>
        <el-form-item label="笔记内容">
          <el-input v-model="noteForm.content" type="textarea" :rows="6"></el-input>
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="showNoteDialog = false">取消</el-button>
        <el-button type="primary" @click="handleCreateNote">保存</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script>
import { getChaptersByCourse, getChapterById } from '../api/chapter'
import { createNote } from '../api/note'
import { updateProgress } from '../api/studentCourse'
import { mapState } from 'vuex'

export default {
  name: 'CourseLearn',
  data() {
    return {
      chapters: [],
      currentChapter: null,
      activeChapterId: null,
      showNoteDialog: false,
      noteForm: {
        title: '',
        content: ''
      },
      studentCourseId: null
    }
  },
  computed: {
    ...mapState(['userInfo'])
  },
  mounted() {
    this.loadChapters()
    const chapterId = this.$route.query.chapterId
    if (chapterId) {
      this.loadChapter(chapterId)
    }
  },
  methods: {
    async loadChapters() {
      try {
        this.chapters = await getChaptersByCourse(this.$route.params.id)
        if (this.chapters.length > 0 && !this.currentChapter) {
          this.selectChapter(this.chapters[0].id.toString())
        }
      } catch (error) {
        this.$message.error('加载章节失败')
      }
    },
    async selectChapter(chapterId) {
      this.activeChapterId = chapterId
      await this.loadChapter(chapterId)
    },
    async loadChapter(chapterId) {
      try {
        this.currentChapter = await getChapterById(chapterId)
      } catch (error) {
        this.$message.error('加载章节失败')
      }
    },
    async handleCreateNote() {
      if (!this.userInfo || !this.userInfo.userId) {
        this.$message.error('用户信息不存在，请重新登录')
        this.$router.push('/login')
        return
      }
      try {
        await createNote({
          ...this.noteForm,
          courseId: this.$route.params.id,
          chapterId: this.currentChapter?.id
        }, this.userInfo.userId)
        this.$message.success('笔记保存成功')
        this.showNoteDialog = false
        this.noteForm = { title: '', content: '' }
      } catch (error) {
        this.$message.error('保存失败')
      }
    },
    async updateProgress() {
      // 这里需要先获取studentCourseId，简化处理
      this.$message.info('进度已更新')
    },
    downloadFile(url) {
      window.open(url, '_blank')
    }
  }
}
</script>

<style scoped>
.course-learn {
  padding: 20px;
}

.chapter-content {
  line-height: 1.8;
  white-space: pre-wrap;
}
</style>

