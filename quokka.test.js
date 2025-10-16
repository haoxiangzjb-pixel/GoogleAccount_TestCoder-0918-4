import React from 'react';
import { render, screen, fireEvent } from '@testing-library/react';
import '@testing-library/jest-dom';
import MyComponent from './MyComponent';

describe('MyComponent', () => {
  test('renders the component with the correct name', () => {
    const mockOnClick = jest.fn();
    render(<MyComponent name="Test User" onClick={mockOnClick} />);
    
    expect(screen.getByText(/hello, test user!/i)).toBeInTheDocument();
    expect(screen.getByRole('button', { name: /click me/i })).toBeInTheDocument();
  });

  test('calls onClick handler when button is clicked', () => {
    const mockOnClick = jest.fn();
    render(<MyComponent name="Test User" onClick={mockOnClick} />);
    
    fireEvent.click(screen.getByRole('button', { name: /click me/i }));
    expect(mockOnClick).toHaveBeenCalledTimes(1);
  });
});