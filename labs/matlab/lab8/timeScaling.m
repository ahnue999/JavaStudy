t  = -1:0.1:3;
x = t.*exp(-t);
a=2;
b=1/2;

subplot(3,1,1)
plot(t,x,'-o','Linewidth',2), grid on
legend('x(t)')

subplot(3,1,2)
plot((1/a) * t,x,'-o','Linewidth',2), grid on
legend('x(2t)')

subplot(3,1,3)
plot((1/b) * t,x,'-o','Linewidth',2), grid on
legend('x(0.5t)')
