% Input signal
x = [1 2 3 4 5];

% Find the length of the signal
N = length(x);

% Apply FFT
X = fft(x, 2*N-1);

% Multiply FFT by its conjugate
Y = X .* conj(X);

% Apply inverse FFT
R = ifft(Y);

% Arrange the autocorrelation values
R = fftshift(R);

% Find lag values
lags = -(N-1):(N-1);

% Display the result
disp('Autocorrelation values:');
disp(real(R));

% Plot the autocorrelation
stem(lags, real(R));
xlabel('Lag');
ylabel('Autocorrelation');
title('Autocorrelation using FFT');
grid on;

