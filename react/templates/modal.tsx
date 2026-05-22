import React from 'react';
import styles from './Modal.module.scss';
export const Modal = ({ open, onClose, children }: any) => {
  if (!open) return null;

  return (
    <div className={styles.overlay} onClick={onClose}>
      <div className={styles.modal} onClick={(e) => e.stopPropagation()}>
        {children}
      </div>
    </div>
  );
};
