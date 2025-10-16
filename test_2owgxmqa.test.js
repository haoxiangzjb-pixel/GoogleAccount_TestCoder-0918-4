import React from 'react';
import { render, screen, fireEvent } from '@testing-library/react';
import SampleComponent from './SampleComponent';

describe('SampleComponent', () => {
  test('renders the component with the correct name', () => {
    const mockClick = jest.fn();
    render(<SampleComponent name="John" onClick={mockClick} />);
    
    const headingElement = screen.getByText(/Hello, John!/i);
    expect(headingElement).toBeInTheDocument();
  });

  test('calls onClick function when button is clicked', () => {
    const mockClick = jest.fn();
    render(<SampleComponent name="Jane" onClick={mockClick} />);
    
    const buttonElement = screen.getByText(/Click me/i);
    fireEvent.click(buttonElement);
    
    expect(mockClick).toHaveBeenCalledTimes(1);
  });

  test('displays different names correctly', () => {
    const { rerender } = render(<SampleComponent name="Alice" onClick={jest.fn()} />);
    
    expect(screen.getByText(/Hello, Alice!/i)).toBeInTheDocument();
    
    rerender(<SampleComponent name="Bob" onClick={jest.fn()} />);
    
    expect(screen.getByText(/Hello, Bob!/i)).toBeInTheDocument();
  });
});