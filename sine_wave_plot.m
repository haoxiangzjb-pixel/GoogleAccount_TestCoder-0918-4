% Generate time vector
t = linspace(0, 2*pi, 1000);

% Generate sine wave
y = sin(t);

% Create the plot
figure;
plot(t, y, 'LineWidth', 2);
xlabel('Time (radians)');
ylabel('Amplitude');
title('Sine Wave Plot');
grid on;

% Get a random filename
randomName = sprintf('sine_plot_%d.m', randi(9999));

% Save the current figure as a .fig file
saveas(gcf, [randomName(1:end-3), '.fig']);

% Display confirmation
fprintf('Plot saved to %s\n', randomName(1:end-3));