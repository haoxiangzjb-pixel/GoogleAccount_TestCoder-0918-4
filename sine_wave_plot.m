% MATLAB script to plot a sine wave
% Generate x values from 0 to 2*pi
x = linspace(0, 2*pi, 1000);

% Calculate sine values
y = sin(x);

% Create the plot
figure;
plot(x, y, 'b-', 'LineWidth', 2);
title('Sine Wave');
xlabel('x (radians)');
ylabel('sin(x)');
grid on;

% Optional: Save the figure as an image
% Uncomment the next line if you want to save the plot
% saveas(gcf, 'sine_wave.png');