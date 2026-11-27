N=input ('enter the length of input signal');
%Prepare to sample a signal for two seconds, at a rate of 100 samples per second.
Fs = 100;
 % Sampling rate
t = [0:2*Fs+1]'/Fs
 % Time points for sampling
x = sin (2*pi*t) + sin(4*pi*t);
subplot (4,1,1); plot (t,x);
title ('signal in time domain');
XK=fft(x,N);
disp(XK);
m=abs(XK);
subplot (4,1,2); plot(m);
title('magnitude spectra');
a=angle (XK);
subplot (4,1,3); plot(a);
title ('Phase spectra');
xn=ifft(XK,N);
disp(xn);
subplot(4,1,4); plot (xn);
title('inverse Fourier transformed')

