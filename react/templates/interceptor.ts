import axios from 'axios';
export const apiClient = axios.create({
  baseURL: process.env.API_URL,
});

apiClient.interceptors.request.use((config) => {
  const token = localStorage.getItem('token');

  if (token) {
    config.headers.Authorization = `Bearer ${token}`;
  }

  return config;
});

apiClient.interceptors.response.use(
  (res) => res,
  (error) => {
    if (error.response?.status === 401) {
      // handle logout
    }
    return Promise.reject(error);
  }
);
