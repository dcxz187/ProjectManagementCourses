<template>
  <div id="app">
    <el-container>
      <el-header v-if="isLoggedIn && userInfo">
        <div class="header-content">
          <h2>在线学习平台</h2>
          <div class="user-info">
            <span>{{ userInfo.realName || userInfo.username }}</span>
            <span class="role-badge" :class="userInfo.role.toLowerCase()">
              {{ roleText[userInfo.role] }}
            </span>
            <el-button @click="logout" type="danger" size="small">退出</el-button>
          </div>
          <div class="nav-menu">
            <el-button v-if="userInfo.role === 'STUDENT'" @click="$router.push('/my-notes')" size="small" text>
              我的笔记
            </el-button>
            <el-button v-if="userInfo.role === 'STUDENT'" @click="$router.push('/my-wrong-questions')" size="small" text>
              错题集
            </el-button>
            <el-button v-if="userInfo.role === 'STUDENT'" @click="$router.push('/my-reports')" size="small" text>
              学习报告
            </el-button>
            <el-button v-if="userInfo.role === 'TEACHER'" @click="$router.push('/teacher/reports')" size="small" text>
              学情分析
            </el-button>
            <el-button v-if="userInfo.role === 'ADMIN'" @click="$router.push('/admin/statistics')" size="small" text>
              数据统计
            </el-button>
            <el-button v-if="userInfo.role === 'ADMIN'" @click="$router.push('/admin/notices')" size="small" text>
              公告管理
            </el-button>
          </div>
        </div>
      </el-header>
      <el-main>
        <router-view />
      </el-main>
    </el-container>
  </div>
</template>

<script>
import { mapState, mapMutations, mapGetters } from 'vuex'

export default {
  name: 'App',
  computed: {
    ...mapGetters(['isLoggedIn', 'userInfo']),
    roleText() {
      return {
        STUDENT: '学生',
        TEACHER: '教师',
        ADMIN: '管理员'
      }
    }
  },
  methods: {
    ...mapMutations(['setLogout']),
    logout() {
      this.setLogout()
      this.$router.push('/login')
    }
  }
}
</script>

<style>
body {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

#app {
  font-family: Avenir, Helvetica, Arial, sans-serif;
  -webkit-font-smoothing: antialiased;
  -moz-osx-font-smoothing: grayscale;
}

.header-content {
  display: flex;
  justify-content: space-between;
  align-items: center;
  height: 100%;
}

.user-info {
  display: flex;
  align-items: center;
  gap: 15px;
}

.nav-menu {
  display: flex;
  align-items: center;
  gap: 10px;
  margin-left: 20px;
}

.role-badge {
  padding: 4px 12px;
  border-radius: 4px;
  font-size: 12px;
  color: white;
}

.role-badge.student {
  background-color: #409eff;
}

.role-badge.teacher {
  background-color: #67c23a;
}

.role-badge.admin {
  background-color: #f56c6c;
}
</style>

