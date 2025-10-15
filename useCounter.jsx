import { useState } from 'react';

// Custom hook that manages a counter state
const useCounter = (initialValue = 0) => {
  const [count, setCount] = useState(initialValue);

  const increment = () => {
    setCount(count + 1);
  };

  const decrement = () => {
    setCount(count - 1);
  };

  const reset = () => {
    setCount(initialValue);
  };

  const update = (newCount) => {
    setCount(newCount);
  };

  return {
    count,
    increment,
    decrement,
    reset,
    update
  };
};

export default useCounter;