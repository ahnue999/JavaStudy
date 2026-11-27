f1 = input ('enter the frequency of signal 1 :')
f2 = input ('enter the frequency of signal 2 :')
fs = 5*max(f1,f2)
N = fs %input('enter the size of fft')
t= 0:1/fs:1-1/fs
x = sin (2*pi*f1*t) + sin (2*pi*f2*t);
subplot (4,1,1); plot(t,x);
title ('signal in time domain');
y=fft(x,N);
disp(y);
m=abs(y);
f = (0: N-1)/ (N/fs)
subplot (4,1,2); plot(f,m);
title ('magnitude spectra');
a=angle(y);
subplot (4,1,3); plot(f,a);
title ('Phase spectra');
xn=ifft(y);
disp(xn);
subplot (4,1,4); plot(t,xn);
title ('inverse Fourier transformed')

