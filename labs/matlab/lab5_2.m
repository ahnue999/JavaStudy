% Define the value of a
a = 2;

% Define time
t = -2:0.01:5;

% Define the causal signal
x = exp(-a*t).*(t>=0);

% Plot the input signal
subplot(2,1,1);
plot(t,x);
xlabel('Time');
ylabel('x(t)');
title('Causal Signal');
grid on;

% Define frequency
f = -5:0.01:5;

% Calculate Fourier Transform
X = 1./(a + 1j*2*pi*f);

% Plot magnitude of Fourier Transform
subplot(2,1,2);
plot(f,abs(X));
xlabel('Frequency');
ylabel('|X(f)|');
title('Fourier Transform Magnitude');
grid on;

