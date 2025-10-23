import React from 'react';
import { render, screen } from '@testing-library/react';
import RandomComponent from './RandomComponent'; // Adjust the import path as needed

describe('RandomComponent', () => {
  test('renders without crashing', () => {
    render(<RandomComponent />);
    expect(screen.getByText(/Random Component/i)).toBeInTheDocument(); // Adjust the text to match your component
  });

  test('matches snapshot', () => {
    const { asFragment } = render(<RandomComponent />);
    expect(asFragment()).toMatchSnapshot();
  });
});