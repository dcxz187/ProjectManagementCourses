import request from './request'

export const getCourses = () => request.get('/courses/public')
export const getCourseById = (id) => request.get(`/courses/${id}`)
export const createCourse = (data, teacherId) => request.post(`/courses?teacherId=${teacherId}`, data)
export const updateCourse = (id, data) => request.put(`/courses/${id}`, data)
export const deleteCourse = (id) => request.delete(`/courses/${id}`)
export const getTeacherCourses = (teacherId) => request.get(`/courses/teacher/${teacherId}`)

