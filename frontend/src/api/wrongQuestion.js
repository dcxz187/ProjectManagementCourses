import request from './request'

export const getWrongQuestionsByStudent = (studentId) => request.get(`/wrong-questions/student/${studentId}`)
export const addWrongQuestion = (data, studentId) => request.post(`/wrong-questions?studentId=${studentId}`, data)
export const deleteWrongQuestion = (id) => request.delete(`/wrong-questions/${id}`)

