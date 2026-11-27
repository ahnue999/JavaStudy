t  = -1:0.1:3;
x = t.*exp(-t);
subplot(2,1,1)
a=2;
b=1/2;
plot(t,x,'-o','Linewidth',2), grid on
legend('x(t)')
subplot(2,1,2)
plot(-t,x,'-o','Linewidth',2), grid on
legend('x(t)')
