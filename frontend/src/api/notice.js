import request from './request'

export const getNotices = () => request.get('/notices')
export const getNoticeById = (id) => request.get(`/notices/${id}`)
export const createNotice = (data) => request.post('/notices', data)
export const updateNotice = (id, data) => request.put(`/notices/${id}`, data)
export const deleteNotice = (id) => request.delete(`/notices/${id}`)

