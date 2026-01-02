import { createRouter, createWebHistory } from 'vue-router'
import store from '../store'

const routes = [
  {
    path: '/',
    redirect: '/courses'
  },
  {
    path: '/login',
    name: 'Login',
    component: () => import('../views/Login.vue'),
    meta: { requiresAuth: false }
  },
  {
    path: '/register',
    name: 'Register',
    component: () => import('../views/Register.vue'),
    meta: { requiresAuth: false }
  },
  {
    path: '/courses',
    name: 'Courses',
    component: () => import('../views/Courses.vue'),
    meta: { requiresAuth: true }
  },
  {
    path: '/course/:id',
    name: 'CourseDetail',
    component: () => import('../views/CourseDetail.vue'),
    meta: { requiresAuth: true }
  },
  {
    path: '/my-courses',
    name: 'MyCourses',
    component: () => import('../views/MyCourses.vue'),
    meta: { requiresAuth: true, roles: ['STUDENT'] }
  },
  {
    path: '/teacher/courses',
    name: 'TeacherCourses',
    component: () => import('../views/TeacherCourses.vue'),
    meta: { requiresAuth: true, roles: ['TEACHER'] }
  },
  {
    path: '/admin/users',
    name: 'AdminUsers',
    component: () => import('../views/AdminUsers.vue'),
    meta: { requiresAuth: true, roles: ['ADMIN'] }
  },
  {
    path: '/course/:id/learn',
    name: 'CourseLearn',
    component: () => import('../views/CourseLearn.vue'),
    meta: { requiresAuth: true, roles: ['STUDENT'] }
  },
  {
    path: '/course/:id/chapters',
    name: 'CourseChapters',
    component: () => import('../views/CourseChapters.vue'),
    meta: { requiresAuth: true, roles: ['TEACHER'] }
  },
  {
    path: '/course/:id/assignments',
    name: 'CourseAssignments',
    component: () => import('../views/CourseAssignments.vue'),
    meta: { requiresAuth: true }
  },
  {
    path: '/course/:id/questions',
    name: 'CourseQuestions',
    component: () => import('../views/CourseQuestions.vue'),
    meta: { requiresAuth: true }
  },
  {
    path: '/course/:id/discussions',
    name: 'CourseDiscussions',
    component: () => import('../views/CourseDiscussions.vue'),
    meta: { requiresAuth: true }
  },
  {
    path: '/course/:id/exams',
    name: 'CourseExams',
    component: () => import('../views/CourseExams.vue'),
    meta: { requiresAuth: true }
  },
  {
    path: '/exam/:examId/take',
    name: 'TakeExam',
    component: () => import('../views/TakeExam.vue'),
    meta: { requiresAuth: true, roles: ['STUDENT'] }
  },
  {
    path: '/my-notes',
    name: 'MyNotes',
    component: () => import('../views/MyNotes.vue'),
    meta: { requiresAuth: true, roles: ['STUDENT'] }
  },
  {
    path: '/my-wrong-questions',
    name: 'MyWrongQuestions',
    component: () => import('../views/MyWrongQuestions.vue'),
    meta: { requiresAuth: true, roles: ['STUDENT'] }
  },
  {
    path: '/my-reports',
    name: 'MyReports',
    component: () => import('../views/MyReports.vue'),
    meta: { requiresAuth: true, roles: ['STUDENT'] }
  },
  {
    path: '/teacher/reports',
    name: 'TeacherReports',
    component: () => import('../views/TeacherReports.vue'),
    meta: { requiresAuth: true, roles: ['TEACHER'] }
  },
  {
    path: '/admin/statistics',
    name: 'AdminStatistics',
    component: () => import('../views/AdminStatistics.vue'),
    meta: { requiresAuth: true, roles: ['ADMIN'] }
  },
  {
    path: '/admin/notices',
    name: 'AdminNotices',
    component: () => import('../views/AdminNotices.vue'),
    meta: { requiresAuth: true, roles: ['ADMIN'] }
  }
]

const router = createRouter({
  history: createWebHistory(),
  routes
})

router.beforeEach((to, from, next) => {
  const isLoggedIn = store.getters.isLoggedIn
  const userRole = store.getters.userInfo?.role

  // 如果已登录，访问登录/注册页面时重定向到课程列表
  if ((to.path === '/login' || to.path === '/register') && isLoggedIn) {
    next('/courses')
    return
  }

  if (to.meta.requiresAuth && !isLoggedIn) {
    next('/login')
  } else if (to.meta.roles && !to.meta.roles.includes(userRole)) {
    next('/courses')
  } else {
    next()
  }
})

export default router

