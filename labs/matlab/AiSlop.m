syms t a w


f = exp(-a*t)*heaviside(t);

FT = fourier(f,t,w)

subplot(211)
fplot(exp(-a*t),[-2,2])
grid on
title('Original Signal')

subplot(212)
fplot(abs(FT),[-2,2])
grid on
title('Magnitude of Fourier Transform')
