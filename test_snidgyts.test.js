import React from 'react';
import { render, screen } from '@testing-library/react';
import SampleComponent from './SampleComponent';

describe('SampleComponent', () => {
  test('renders title and description correctly', () => {
    const title = 'Test Title';
    const description = 'Test Description';
    
    render(<SampleComponent title={title} description={description} />);
    
    expect(screen.getByText(title)).toBeInTheDocument();
    expect(screen.getByText(description)).toBeInTheDocument();
  });

  test('renders without crashing with empty props', () => {
    render(<SampleComponent />);
    
    // Check that component renders without errors
    expect(screen.getByRole('generic', { className: 'sample-component' })).toBeInTheDocument();
  });

  test('handles special characters in props', () => {
    const title = '<Special> Title & More';
    const description = 'Description with "quotes" and other characters';
    
    render(<SampleComponent title={title} description={description} />);
    
    expect(screen.getByText(title)).toBeInTheDocument();
    expect(screen.getByText(description)).toBeInTheDocument();
  });
});