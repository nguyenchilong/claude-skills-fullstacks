import React from 'react';
import { useForm } from 'react-hook-form';
import styles from './Form.module.scss';
type FormValues = {
  email: string;
};

export const Form = () => {
  const { register, handleSubmit } = useForm<FormValues>();

  const onSubmit = (data: FormValues) => {
    console.log(data);
  };

  return (
    <form className={styles.form} onSubmit={handleSubmit(onSubmit)}>
      <input {...register('email')} placeholder="Email" />
      <button type="submit">Submit</button>
    </form>
  );
};
