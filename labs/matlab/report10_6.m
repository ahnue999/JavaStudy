syms s t
H = 20*s / (15*s^2 + 23 * s+ 16);
vi = 2.3 * exp(-2*t) *cos(5*t+pi/6);
Vi = laplace(vi, t, s);
Vo = simplify(H * Vi);
vo = simplify(ilaplace(Vo, s, t));
pretty(vpa(vo, 5))
