<template>
  <div class="course-detail">
    <el-card v-if="course">
      <h1>{{ course.title }}</h1>
      <p>{{ course.description }}</p>
      <div class="course-meta">
        <span>价格: ¥{{ course.price || 0 }}</span>
        <span>学习人数: {{ course.studentCount || 0 }}</span>
        <span>状态: {{ course.status === 'PUBLISHED' ? '已发布' : course.status === 'DRAFT' ? '草稿' : '已下架' }}</span>
      </div>
      <div class="actions">
        <template v-if="userInfo && userInfo.role === 'STUDENT'">
          <el-button type="primary" @click="handleEnroll" :disabled="isEnrolled">
            {{ isEnrolled ? '已报名' : '立即报名' }}
          </el-button>
          <el-button v-if="isEnrolled" @click="$router.push(`/course/${course.id}/learn`)">开始学习</el-button>
        </template>
        <template v-else-if="userInfo && userInfo.role === 'TEACHER' && course.teacher?.id === userInfo.userId">
          <el-button @click="$router.push(`/course/${course.id}/chapters`)">管理章节</el-button>
          <el-button @click="$router.push(`/course/${course.id}/assignments`)">管理作业</el-button>
          <el-button @click="$router.push(`/course/${course.id}/exams`)">管理考试</el-button>
        </template>
      </div>
      <el-tabs v-model="activeTab" style="margin-top: 20px">
        <el-tab-pane label="章节" name="chapters">
          <el-button v-if="userInfo && userInfo.role === 'TEACHER'" @click="handleAddChapter" type="primary" size="small">添加章节</el-button>
          <el-table :data="chapters" style="width: 100%; margin-top: 10px">
            <el-table-column prop="title" label="章节标题"></el-table-column>
            <el-table-column prop="orderIndex" label="顺序"></el-table-column>
            <el-table-column label="操作">
              <template #default="scope">
                <el-button size="small" @click="viewChapter(scope.row)">查看</el-button>
                <el-button v-if="userInfo && userInfo.role === 'TEACHER'" size="small" @click="editChapter(scope.row)">编辑</el-button>
                <el-button v-if="userInfo && userInfo.role === 'TEACHER'" size="small" type="danger" @click="deleteChapter(scope.row.id)">删除</el-button>
              </template>
            </el-table-column>
          </el-table>
        </el-tab-pane>
        <el-tab-pane label="作业" name="assignments">
          <el-button @click="$router.push(`/course/${course.id}/assignments`)">查看所有作业</el-button>
        </el-tab-pane>
        <el-tab-pane label="讨论" name="discussions">
          <el-button @click="$router.push(`/course/${course.id}/discussions`)">进入讨论区</el-button>
        </el-tab-pane>
        <el-tab-pane label="提问" name="questions">
          <el-button @click="$router.push(`/course/${course.id}/questions`)">查看提问</el-button>
        </el-tab-pane>
      </el-tabs>
    </el-card>

    <el-dialog v-model="showChapterDialog" :title="chapterForm.id ? '编辑章节' : '添加章节'" width="600px">
      <el-form :model="chapterForm" label-width="100px">
        <el-form-item label="章节标题">
          <el-input v-model="chapterForm.title"></el-input>
        </el-form-item>
        <el-form-item label="章节内容">
          <el-input v-model="chapterForm.content" type="textarea" :rows="4"></el-input>
        </el-form-item>
        <el-form-item label="视频文件">
          <el-upload
            :http-request="handleVideoUpload"
            :on-remove="handleVideoRemove"
            :before-upload="beforeVideoUpload"
            :file-list="videoFileList"
            :limit="1"
            accept="video/*">
            <el-button size="small" type="primary">点击上传</el-button>
            <template #tip>
              <div class="el-upload__tip">只能上传视频文件，且不超过500MB</div>
            </template>
          </el-upload>
          <div v-if="chapterForm.videoUrl" style="margin-top: 10px; color: #67c23a;">
            <i class="el-icon-check"></i> 已上传: {{ getFileName(chapterForm.videoUrl) }}
          </div>
        </el-form-item>
        <el-form-item label="文档文件">
          <el-upload
            :http-request="handleDocumentUpload"
            :on-remove="handleDocumentRemove"
            :before-upload="beforeDocumentUpload"
            :file-list="documentFileList"
            :limit="1"
            accept=".pdf,.doc,.docx,.ppt,.pptx,.txt">
            <el-button size="small" type="primary">点击上传</el-button>
            <template #tip>
              <div class="el-upload__tip">只能上传PDF、Word、PPT、TXT等文档文件，且不超过100MB</div>
            </template>
          </el-upload>
          <div v-if="chapterForm.documentUrl" style="margin-top: 10px; color: #67c23a;">
            <i class="el-icon-check"></i> 已上传: {{ getFileName(chapterForm.documentUrl) }}
          </div>
        </el-form-item>
        <el-form-item label="顺序">
          <el-input-number v-model="chapterForm.orderIndex" :min="1"></el-input-number>
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="showChapterDialog = false">取消</el-button>
        <el-button type="primary" @click="handleCreateChapter">确定</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script>
import { getCourseById } from '../api/course'
import { enrollCourse, getStudentCourses } from '../api/studentCourse'
import { getChaptersByCourse, createChapter, updateChapter, deleteChapter } from '../api/chapter'
import { uploadFile } from '../api/file'
import { mapState } from 'vuex'

export default {
  name: 'CourseDetail',
  data() {
    return {
      course: null,
      isEnrolled: false,
      activeTab: 'chapters',
      chapters: [],
      showChapterDialog: false,
      chapterForm: {
        title: '',
        content: '',
        videoUrl: '',
        documentUrl: '',
        orderIndex: 1
      },
      videoFileList: [],
      documentFileList: []
    }
  },
  computed: {
    ...mapState(['userInfo'])
  },
  mounted() {
    this.loadCourse()
    this.loadChapters()
    this.checkEnrollment()
  },
  methods: {
    async loadCourse() {
      try {
        this.course = await getCourseById(this.$route.params.id)
      } catch (error) {
        this.$message.error('加载课程失败')
      }
    },
    async checkEnrollment() {
      if (!this.userInfo || !this.userInfo.userId || this.userInfo.role !== 'STUDENT') {
        return
      }
      try {
        const studentCourses = await getStudentCourses(this.userInfo.userId)
        this.isEnrolled = studentCourses.some(sc => sc.course?.id === parseInt(this.$route.params.id))
      } catch (error) {
        console.error('检查报名状态失败', error)
      }
    },
    async loadChapters() {
      try {
        this.chapters = await getChaptersByCourse(this.$route.params.id)
      } catch (error) {
        console.error('加载章节失败', error)
      }
    },
    async handleEnroll() {
      if (!this.userInfo || !this.userInfo.userId) {
        this.$message.error('用户信息不存在，请重新登录')
        this.$router.push('/login')
        return
      }
      try {
        await enrollCourse(this.userInfo.userId, this.course.id)
        this.$message.success('报名成功')
        this.isEnrolled = true
        // 更新课程学习人数
        if (this.course) {
          this.course.studentCount = (this.course.studentCount || 0) + 1
        }
      } catch (error) {
        const errorMessage = error.response?.data?.message || '报名失败'
        // 如果是已经报名的错误，自动更新状态
        if (error.response?.status === 409 || errorMessage.includes('已经报名')) {
          this.isEnrolled = true
          this.$message.warning('您已经报名过该课程')
        } else {
          this.$message.error(errorMessage)
        }
      }
    },
    async handleCreateChapter() {
      try {
        if (this.chapterForm.id) {
          // 编辑章节
          await updateChapter(this.chapterForm.id, {
            courseId: this.course.id,
            title: this.chapterForm.title,
            content: this.chapterForm.content,
            videoUrl: this.chapterForm.videoUrl,
            documentUrl: this.chapterForm.documentUrl,
            orderIndex: this.chapterForm.orderIndex
          })
          this.$message.success('更新成功')
        } else {
          // 创建章节
          await createChapter({
            courseId: this.course.id,
            ...this.chapterForm
          })
          this.$message.success('创建成功')
        }
        this.showChapterDialog = false
        // 重置表单
        this.chapterForm = {
          title: '',
          content: '',
          videoUrl: '',
          documentUrl: '',
          orderIndex: 1
        }
        this.videoFileList = []
        this.documentFileList = []
        this.loadChapters()
      } catch (error) {
        this.$message.error(this.chapterForm.id ? '更新失败' : '创建失败')
      }
    },
    viewChapter(chapter) {
      this.$router.push(`/course/${this.course.id}/learn?chapterId=${chapter.id}`)
    },
    handleAddChapter() {
      // 重置表单
      this.chapterForm = {
        title: '',
        content: '',
        videoUrl: '',
        documentUrl: '',
        orderIndex: 1
      }
      this.videoFileList = []
      this.documentFileList = []
      this.showChapterDialog = true
    },
    editChapter(chapter) {
      this.chapterForm = { ...chapter }
      // 设置文件列表显示
      this.videoFileList = chapter.videoUrl ? [{
        name: this.getFileName(chapter.videoUrl),
        url: chapter.videoUrl
      }] : []
      this.documentFileList = chapter.documentUrl ? [{
        name: this.getFileName(chapter.documentUrl),
        url: chapter.documentUrl
      }] : []
      this.showChapterDialog = true
    },
    async handleVideoUpload(options) {
      try {
        const response = await uploadFile(options.file, 'videos')
        if (response && response.fileUrl) {
          this.chapterForm.videoUrl = response.fileUrl
          this.videoFileList = [{
            name: response.fileName || options.file.name,
            url: response.fileUrl
          }]
          this.$message.success('视频上传成功')
        } else {
          this.$message.error('视频上传失败')
        }
      } catch (error) {
        this.$message.error('视频上传失败: ' + (error.response?.data?.message || error.message))
      }
    },
    handleVideoRemove() {
      this.chapterForm.videoUrl = ''
      this.videoFileList = []
    },
    beforeVideoUpload(file) {
      const isVideo = file.type.startsWith('video/')
      const isLt500M = file.size / 1024 / 1024 < 500

      if (!isVideo) {
        this.$message.error('只能上传视频文件!')
        return false
      }
      if (!isLt500M) {
        this.$message.error('视频文件大小不能超过 500MB!')
        return false
      }
      return true
    },
    async handleDocumentUpload(options) {
      try {
        const response = await uploadFile(options.file, 'documents')
        if (response && response.fileUrl) {
          this.chapterForm.documentUrl = response.fileUrl
          this.documentFileList = [{
            name: response.fileName || options.file.name,
            url: response.fileUrl
          }]
          this.$message.success('文档上传成功')
        } else {
          this.$message.error('文档上传失败')
        }
      } catch (error) {
        this.$message.error('文档上传失败: ' + (error.response?.data?.message || error.message))
      }
    },
    handleDocumentRemove() {
      this.chapterForm.documentUrl = ''
      this.documentFileList = []
    },
    beforeDocumentUpload(file) {
      const allowedTypes = [
        'application/pdf',
        'application/msword',
        'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
        'application/vnd.ms-powerpoint',
        'application/vnd.openxmlformats-officedocument.presentationml.presentation',
        'text/plain'
      ]
      const isDocument = allowedTypes.includes(file.type) || 
                         file.name.endsWith('.pdf') || 
                         file.name.endsWith('.doc') || 
                         file.name.endsWith('.docx') || 
                         file.name.endsWith('.ppt') || 
                         file.name.endsWith('.pptx') || 
                         file.name.endsWith('.txt')
      const isLt100M = file.size / 1024 / 1024 < 100

      if (!isDocument) {
        this.$message.error('只能上传PDF、Word、PPT、TXT等文档文件!')
        return false
      }
      if (!isLt100M) {
        this.$message.error('文档文件大小不能超过 100MB!')
        return false
      }
      return true
    },
    getFileName(url) {
      if (!url) return ''
      // 从URL中提取文件名
      const parts = url.split('/')
      return parts[parts.length - 1] || url
    },
    async deleteChapter(id) {
      try {
        await this.$confirm('确定删除该章节吗？', '提示', {
          confirmButtonText: '确定',
          cancelButtonText: '取消',
          type: 'warning'
        })
        await deleteChapter(id)
        this.$message.success('删除成功')
        this.loadChapters()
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
.course-detail {
  padding: 20px;
}

.course-meta {
  margin: 20px 0;
  display: flex;
  gap: 20px;
}

.actions {
  margin-top: 20px;
}
</style>

