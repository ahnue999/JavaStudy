% Define wave parameters
A = 1;              % Amplitude
f = 4;              % Frequency in Hz (5 cycles per second)
Fs = 1000;          % Sampling frequency in Hz
T = 1;              % Total duration in seconds

% Create time vector
t = 0:1/Fs:T;

% Generate sine wave
y = A * sin(2 * pi * 4 * t);
z = A * sin(2 * pi * 2 * t);

% Plot the wave
figure;
plot(t, z, 'LineWidth', 1.5);
hold on;
plot(t, y, 'LineWidth', 1.5);

xlabel('Time (seconds)');
ylabel('Amplitude');
title('Sine Wave Example');
grid on;
