import { gql, request } from 'graphql-request';
export class GraphQLClient {
  constructor(private endpoint: string) {}

  async query<T>(query: string, variables?: Record<string, any>): Promise<T> {
    return request(this.endpoint, gql`${query}`, variables);
  }
}
