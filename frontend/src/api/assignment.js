import request from './request'

export const getAssignmentsByCourse = (courseId) => request.get(`/assignments/course/${courseId}`)
export const getAssignmentById = (id) => request.get(`/assignments/${id}`)
export const createAssignment = (data) => request.post('/assignments', data)
export const updateAssignment = (id, data) => request.put(`/assignments/${id}`, data)
export const deleteAssignment = (id) => request.delete(`/assignments/${id}`)
export const submitAssignment = (assignmentId, data) => request.post(`/assignments/${assignmentId}/submit`, data)
export const gradeSubmission = (submissionId, data) => request.put(`/assignments/submissions/${submissionId}/grade`, data)
export const getSubmissionsByAssignment = (assignmentId) => request.get(`/assignments/${assignmentId}/submissions`)
export const getSubmissionsByStudent = (studentId) => request.get(`/assignments/student/${studentId}/submissions`)

