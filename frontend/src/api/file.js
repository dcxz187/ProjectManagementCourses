import request from './request'

export const uploadFile = (file, folder) => {
  const formData = new FormData()
  formData.append('file', file)
  if (folder) {
    formData.append('folder', folder)
  }
  // axios会自动处理FormData，不需要手动设置Content-Type
  return request.post('/files/upload', formData)
}

export const downloadFile = (folder, filename) => {
  return request.get(`/files/download/${folder}/${filename}`, {
    responseType: 'blob'
  })
}

