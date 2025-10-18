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

  test('renders different content when props change', () => {
    const title = 'Another Title';
    const description = 'Another Description';
    
    render(<SampleComponent title={title} description={description} />);
    
    expect(screen.getByText(title)).toBeInTheDocument();
    expect(screen.getByText(description)).toBeInTheDocument();
  });

  test('has correct class name on container div', () => {
    const title = 'Title';
    const description = 'Description';
    
    render(<SampleComponent title={title} description={description} />);
    
    const container = screen.getByRole('generic', { hidden: true }); // Gets the div element
    expect(container).toHaveClass('sample-component');
  });
});