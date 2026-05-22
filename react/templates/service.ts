import { Repository } from './repository';
export class Service {
  constructor(private repo = new Repository()) {}

  async getUserProfile(id: string) {
    const res = await this.repo.getById(id);

    return {
      ...res.data,
      status: 'success',
    };
  }
}
