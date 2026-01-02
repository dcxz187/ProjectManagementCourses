import request from './request'

export const enrollCourse = (studentId, courseId) => 
  request.post('/student-courses/enroll', { studentId, courseId })

export const getStudentCourses = (studentId) => 
  request.get(`/student-courses/student/${studentId}`)

export const updateProgress = (id, progress) => 
  request.put(`/student-courses/${id}/progress`, { progress })

