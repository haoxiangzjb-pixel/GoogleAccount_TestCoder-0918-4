% MATLAB script to plot a sine wave
% Generated on: October 18, 2025

% Define the x-axis values
x = linspace(0, 4*pi, 1000);

% Calculate the sine values
y = sin(x);

% Create the plot
figure;
plot(x, y, 'b-', 'LineWidth', 2);

% Add labels and title
xlabel('x');
ylabel('sin(x)');
title('Sine Wave Plot');

% Add grid for better visualization
grid on;

% Set axis limits for better view
xlim([0, 4*pi]);
ylim([-1.2, 1.2]);

% Add some styling
set(gca, 'FontSize', 12);