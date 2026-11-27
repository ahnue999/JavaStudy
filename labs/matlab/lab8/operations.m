t = 0:0.001:1;
L = length(t);
f1 = 1;
f2 = 3;
x1 = sin(2*pi*f1*t);
x2 = sin(2*pi*f2*t);
figure;
subplot(3, 2, 1);
plot(t,x1,'b',t,x2,'r');
title('The signals x1(t) and x2(t)');
x3 = x1 + x2;
subplot(3, 2, 2);
plot(t, x3);
title('The sum of x1 & x2');
x4 = x1 .* x2; % .* is element multiplication, while normal * is Matrix multiplication
subplot(3, 2, 3);
plot(t, x4);
title('The product of x1 & x2');
t = -1:0.001:0;
x5 = sin(2*pi*f1*(-t));
x6 = sin(2*pi*f2*(-t));
subplot(3, 2, 4)
plot(t,x5,'b',t,x6,'r')
title('Folding');
x7 = [zeros(1, 200), x2(1:(L-200))];
subplot(3, 2, 5);
plot(t, x7);
title('shifting of x2');
x8 = x2.^2;
subplot(3, 2, 6);
plot(t, x8);
title('x^2');
