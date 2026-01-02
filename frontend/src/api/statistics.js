import request from './request'

export const getPlatformStatistics = () => request.get('/statistics/platform')
export const getCourseStatistics = (courseId) => request.get(`/statistics/course/${courseId}`)

