<template>
  <div class="admin-users">
    <h1>用户管理</h1>
    <el-table :data="users" style="width: 100%">
      <el-table-column prop="username" label="用户名"></el-table-column>
      <el-table-column prop="realName" label="真实姓名"></el-table-column>
      <el-table-column prop="email" label="邮箱"></el-table-column>
      <el-table-column prop="role" label="角色">
        <template #default="scope">
          <el-tag :type="getRoleType(scope.row.role)">{{ getRoleText(scope.row.role) }}</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="操作">
        <template #default="scope">
          <el-button @click="editUser(scope.row)">编辑</el-button>
          <el-button type="danger" @click="deleteUser(scope.row.id)">删除</el-button>
        </template>
      </el-table-column>
    </el-table>
  </div>
</template>

<script>
import { getUsers, deleteUser, updateUser } from '../api/user'

export default {
  name: 'AdminUsers',
  data() {
    return {
      users: []
    }
  },
  mounted() {
    this.loadUsers()
  },
  methods: {
    async loadUsers() {
      try {
        this.users = await getUsers()
      } catch (error) {
        this.$message.error('加载失败')
      }
    },
    getRoleText(role) {
      const map = {
        STUDENT: '学生',
        TEACHER: '教师',
        ADMIN: '管理员'
      }
      return map[role] || role
    },
    getRoleType(role) {
      const map = {
        STUDENT: 'primary',
        TEACHER: 'success',
        ADMIN: 'danger'
      }
      return map[role] || ''
    },
    editUser(user) {
      this.$prompt('请输入新信息', '编辑用户', {
        confirmButtonText: '确定',
        cancelButtonText: '取消',
        inputValue: user.realName
      }).then(({ value }) => {
        this.updateUser(user.id, { ...user, realName: value })
      }).catch(() => {})
    },
    async updateUser(id, data) {
      try {
        await updateUser(id, data)
        this.$message.success('更新成功')
        this.loadUsers()
      } catch (error) {
        this.$message.error('更新失败')
      }
    },
    async deleteUser(id) {
      try {
        await deleteUser(id)
        this.$message.success('删除成功')
        this.loadUsers()
      } catch (error) {
        this.$message.error('删除失败')
      }
    }
  }
}
</script>

<style scoped>
.admin-users {
  padding: 20px;
}
</style>

