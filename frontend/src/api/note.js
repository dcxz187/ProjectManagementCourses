import request from './request'

export const getNotesByStudent = (studentId) => request.get(`/notes/student/${studentId}`)
export const getNotesByStudentAndCourse = (studentId, courseId) => request.get(`/notes/student/${studentId}/course/${courseId}`)
export const createNote = (data, studentId) => request.post(`/notes?studentId=${studentId}`, data)
export const updateNote = (id, data) => request.put(`/notes/${id}`, data)
export const deleteNote = (id) => request.delete(`/notes/${id}`)
export const getNoteById = (id) => request.get(`/notes/${id}`)

