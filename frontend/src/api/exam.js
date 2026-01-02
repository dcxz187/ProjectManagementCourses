import request from './request'

export const getExamsByCourse = (courseId) => request.get(`/exams/course/${courseId}`)
export const getExamById = (id) => request.get(`/exams/${id}`)
export const createExam = (data) => request.post('/exams', data)
export const addExamQuestion = (examId, data) => request.post(`/exams/${examId}/questions`, data)
export const getQuestionsByExam = (examId) => request.get(`/exams/${examId}/questions`)
export const startExam = (examId, data) => request.post(`/exams/${examId}/start`, data)
export const submitExam = (submissionId, data) => request.post(`/exams/submissions/${submissionId}/submit`, data)
export const getSubmissionsByExam = (examId) => request.get(`/exams/${examId}/submissions`)
export const getSubmissionsByStudent = (studentId) => request.get(`/exams/student/${studentId}/submissions`)

