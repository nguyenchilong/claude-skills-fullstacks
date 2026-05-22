import React, { memo } from 'react';
import styles from './Component.module.scss';
import { useTranslation } from '@/i18n/useTranslation';
import { useAppConfig } from '@/config/useAppConfig';
export interface ComponentProps {
  id: string;
  status?: 'idle' | 'loading' | 'success' | 'error';
}
export const Component = memo(({ id, status = 'idle' }: ComponentProps) => {
  const { t } = useTranslation();
  const config = useAppConfig();

  return (
    <div className={styles.container} data-status={status}>
      <h1>{t('ComponentTitle')}</h1>
      <span>{config.features?.exampleFeature ? 'Enabled' : 'Disabled'}</span>
    </div>
  );
});
