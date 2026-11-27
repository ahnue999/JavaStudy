n = -2:4;
n1=-fliplr(n); %n1 = -4 -3 .... 1 2
x = 0.9.^n;
x1=fliplr(x);
subplot(1,2,1)
stem(n,x,'fill','linewidth',2)
title('x[n]=0.9.^n')
subplot(1,2,2)
stem(n1,x1,'fill','linewidth',2)
title('x[-n]')
