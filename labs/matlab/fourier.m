syms x
f = exp(-2*x^2);
FT = fourier(f)
subplot(211)
ezplot(f,[-2,2])
subplot(212)
ezplot(FT,[-2,2])
