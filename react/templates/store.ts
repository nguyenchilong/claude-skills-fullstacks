import { create } from 'zustand';
interface ExampleState {
  status: 'idle' | 'loading' | 'success' | 'error';
  setStatus: (status: ExampleState['status']) => void;
}

export const useExampleStore = create<ExampleState>((set) => ({
  status: 'idle',
  setStatus: (status) => set({ status }),
}));
