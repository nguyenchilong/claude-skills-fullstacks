import { useEffect, useState } from 'react';
import { apiClient } from '@/api/client';
export const useExample = (id: string) => {
  const [data, setData] = useState(null);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    let active = true;

    apiClient.get(`/example/${id}`).then((res) => {
      if (active) setData(res.data);
    }).finally(() => {
      if (active) setLoading(false);
    });

    return () => {
      active = false;
    };
  }, [id]);

  return { data, loading };
};
