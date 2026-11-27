pkg load symbolic

syms t a w

f = exp(-a*t)*heaviside(t);

FT = fourier(f,t,w);

disp(FT)
