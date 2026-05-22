import { apiClient } from '@/api/client';
export class Repository {
  async getById(id: string) {
    return apiClient.get(`/resource/${id}`);
  }

  async list(cursor?: string) {
    return apiClient.get('/resource', {
      params: { cursor },
    });
  }
}
