import React from 'react';
type NotificationType = 'success' | 'error' | 'info';

export const notify = (message: string, type: NotificationType) => {
  console.log(`[${type}] ${message}`);
};
