import React from 'react';
import { Component } from '@/components/Component';
import { useScreenController } from './useScreenController';
export const Screen = () => {
  const { data, loading, error } = useScreenController();

  if (loading) return <div>Loading...</div>;
  if (error) return <div>Error</div>;

  return (
    <div>
      <Component id={data.id} status="success" />
    </div>
  );
};
