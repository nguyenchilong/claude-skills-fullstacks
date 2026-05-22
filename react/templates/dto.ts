import { z } from 'zod';
export const ExampleDTO = z.object({
  id: z.string(),
  status: z.enum(['idle', 'loading', 'success', 'error']),
});
export type ExampleDTOType = z.infer<typeof ExampleDTO>;
