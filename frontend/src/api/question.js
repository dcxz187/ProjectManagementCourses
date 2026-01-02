import request from './request'

export const getQuestionsByCourse = (courseId) => request.get(`/questions/course/${courseId}`)
export const getPendingQuestions = (courseId) => request.get(`/questions/course/${courseId}/pending`)
export const askQuestion = (data) => request.post('/questions/ask', data)
export const answerQuestion = (questionId, data) => request.put(`/questions/${questionId}/answer`, data)
export const getQuestionsByStudent = (studentId) => request.get(`/questions/student/${studentId}`)
export const getQuestionsByTeacher = (teacherId) => request.get(`/questions/teacher/${teacherId}`)

