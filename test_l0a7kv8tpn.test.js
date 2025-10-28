import React from 'react';
import { render, screen, fireEvent } from '@testing-library/react';
import MyComponent from './MyComponent';

describe('MyComponent', () => {
  test('renders the component with the correct name', () => {
    const mockOnClick = jest.fn();
    render(<MyComponent name="John" onClick={mockOnClick} />);

    const headingElement = screen.getByRole('heading', { name: /hello, john!/i });
    expect(headingElement).toBeInTheDocument();

    const buttonElement = screen.getByRole('button', { name: /click me/i });
    expect(buttonElement).toBeInTheDocument();
  });

  test('calls onClick when button is clicked', () => {
    const mockOnClick = jest.fn();
    render(<MyComponent name="Jane" onClick={mockOnClick} />);

    const buttonElement = screen.getByRole('button', { name: /click me/i });
    fireEvent.click(buttonElement);

    expect(mockOnClick).toHaveBeenCalledTimes(1);
  });

  test('displays the correct name in the heading', () => {
    const mockOnClick = jest.fn();
    render(<MyComponent name="Alice" onClick={mockOnClick} />);

    const headingElement = screen.getByText(/hello, alice!/i);
    expect(headingElement).toBeInTheDocument();
  });
});