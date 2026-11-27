t = 0:0.001:5;

ta = t;
xa = ta .* cos(2 * pi * ta);

subplot(5, 1, 1);
plot(ta, xa);
title("x(t)");

tb = -5:0.001:0;
xb = -tb .* cos(2 * pi * tb);
subplot(5, 1, 2);
plot(tb, xb);
title("x(-t)");

tc = t*5;
xc = tc/5 .* cos(2 * pi * tc/5);
subplot(5, 1, 3);
plot(tc, xc);
title("x(t/5)");

td = -1/3:0.001:4/3;
xd = (1+3*td) .* cos(2 * pi * (1+3*td));
subplot(5, 1, 4);
plot(td, xd);
title("x(1+3t)");

te = -2:0.001:-1/3;
xe = -(1+3*td) .* cos(2 * pi * -(1+3*td));
subplot(5, 1, 5);
plot(te, xe);
title("x(-1-3t)");
