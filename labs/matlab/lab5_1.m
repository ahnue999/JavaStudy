syms x
f = x;
FT = fourier(f)
subplot(211)
ezplot(f,[-2,2])
subplot(212)
ezplot(FT,[-2,2])
