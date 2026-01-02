import request from './request'

export const getDiscussionsByCourse = (courseId) => request.get(`/discussions/course/${courseId}`)
export const createDiscussion = (data) => request.post('/discussions', data)
export const replyDiscussion = (discussionId, data) => request.post(`/discussions/${discussionId}/reply`, data)
export const getRepliesByDiscussion = (discussionId) => request.get(`/discussions/${discussionId}/replies`)

