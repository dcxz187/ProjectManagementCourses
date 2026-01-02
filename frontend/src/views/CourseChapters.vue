<template>
  <div class="course-chapters">
    <div class="header">
      <h1>章节管理</h1>
      <el-button @click="showCreateDialog = true" type="primary">添加章节</el-button>
    </div>

    <el-table :data="chapters" style="width: 100%">
      <el-table-column prop="title" label="章节标题"></el-table-column>
      <el-table-column prop="orderIndex" label="顺序"></el-table-column>
      <el-table-column label="操作">
        <template #default="scope">
          <el-button size="small" @click="editChapter(scope.row)">编辑</el-button>
          <el-button size="small" type="danger" @click="deleteChapter(scope.row.id)">删除</el-button>
        </template>
      </el-table-column>
    </el-table>

    <el-dialog v-model="showCreateDialog" title="添加章节" width="600px">
      <el-form :model="chapterForm" label-width="100px">
        <el-form-item label="章节标题">
          <el-input v-model="chapterForm.title"></el-input>
        </el-form-item>
        <el-form-item label="章节内容">
          <el-input v-model="chapterForm.content" type="textarea" :rows="6"></el-input>
        </el-form-item>
        <el-form-item label="视频链接">
          <el-input v-model="chapterForm.videoUrl"></el-input>
        </el-form-item>
        <el-form-item label="文档链接">
          <el-input v-model="chapterForm.documentUrl"></el-input>
        </el-form-item>
        <el-form-item label="顺序">
          <el-input-number v-model="chapterForm.orderIndex" :min="1"></el-input-number>
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="showCreateDialog = false">取消</el-button>
        <el-button type="primary" @click="handleSave">确定</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script>
import { getChaptersByCourse, createChapter, updateChapter, deleteChapter } from '../api/chapter'

export default {
  name: 'CourseChapters',
  data() {
    return {
      chapters: [],
      showCreateDialog: false,
      chapterForm: {
        title: '',
        content: '',
        videoUrl: '',
        documentUrl: '',
        orderIndex: 1
      },
      isEdit: false,
      currentChapterId: null
    }
  },
  mounted() {
    this.loadChapters()
  },
  methods: {
    async loadChapters() {
      try {
        this.chapters = await getChaptersByCourse(this.$route.params.id)
      } catch (error) {
        this.$message.error('加载章节失败')
      }
    },
    async handleSave() {
      try {
        if (this.isEdit) {
          await updateChapter(this.currentChapterId, this.chapterForm)
          this.$message.success('更新成功')
        } else {
          await createChapter({
            courseId: this.$route.params.id,
            ...this.chapterForm
          })
          this.$message.success('创建成功')
        }
        this.showCreateDialog = false
        this.chapterForm = { title: '', content: '', videoUrl: '', documentUrl: '', orderIndex: 1 }
        this.isEdit = false
        this.loadChapters()
      } catch (error) {
        this.$message.error('操作失败')
      }
    },
    editChapter(chapter) {
      this.currentChapterId = chapter.id
      this.chapterForm = { ...chapter }
      this.isEdit = true
      this.showCreateDialog = true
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
.course-chapters {
  padding: 20px;
}

.header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
}
</style>

