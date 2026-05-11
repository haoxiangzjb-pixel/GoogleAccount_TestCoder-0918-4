import React, { useState } from 'react';

function Counter() {
  const [count, setCount] = useState(0);

  const increment = () => setCount(count + 1);
  const decrement = () => setCount(count - 1);
  const reset = () => setCount(0);

  return (
    <div style={{ textAlign: 'center', padding: '20px' }}>
      <h2>Contador: {count}</h2>
      <button onClick={decrement} style={{ margin: '0 5px' }}>Diminuir</button>
      <button onClick={reset} style={{ margin: '0 5px' }}>Resetar</button>
      <button onClick={increment} style={{ margin: '0 5px' }}>Incrementar</button>
    </div>
  );
}

export default Counter;
