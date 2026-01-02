import request from './request'

export const getStudentProgressReport = (studentId) => request.get(`/reports/student/${studentId}/progress`)
export const getCourseLearningReport = (courseId) => request.get(`/reports/course/${courseId}/learning`)

