t1 = 0:0.01:4;
x1 = zeros(size(t1));
x1(t1 >= 0 & t1 <= 2) = t1(t1 >= 0 & t1 <= 2);
x1(t1 > 2 & t1 <= 4) = 4 - t1(t1 > 2 & t1 <= 4);
figure;
subplot(5,1,1);
plot(t1,x1); grid on;
title('x(t)');

t2 = -4:0.01:0;
x2 = zeros(size(t2));
x2(t2 >= -2 & t2 <= 0) = -t2(t2 >= -2 & t2 <= 0);
x2(t2 >= -4 & t2 < -2) = 4 + t2(t2 >= -4 & t2 < -2);
subplot(5,1,2);
plot(t2,x2); grid on;
title('x(-t)');

t3 = 0:0.01:20;
x3 = zeros(size(t3));
x3(t3 >= 0 & t3 <= 10) = t3(t3 >= 0 & t3 <= 10)/5;
x3(t3 > 10 & t3 <= 20) = 4 - t3(t3 > 10 & t3 <= 20)/5;
subplot(5,1,3);
plot(t3,x3); grid on;
title('x(t/5)');

t4 = -1/3:0.001:1;
x4 = zeros(size(t4));
x4(t4 >= -1/3 & t4 <= 1/3) = 1 + 3*t4(t4 >= -1/3 & t4 <= 1/3);
x4(t4 > 1/3 & t4 <= 1) = 4 - (1 + 3*t4(t4 > 1/3 & t4 <= 1));
subplot(5,1,4);
plot(t4,x4); grid on;
title('x(1+3t)');

t5 = -5/3:0.001:-1/3;
x5 = zeros(size(t5));
x5(t5 >= -1 & t5 <= -1/3) = -1 - 3*t5(t5 >= -1 & t5 <= -1/3);
x5(t5 >= -5/3 & t5 < -1) = 5 + 3*t5(t5 >= -5/3 & t5 < -1);
subplot(5,1,5);
plot(t5,x5); grid on;
title('x(-1-3t)');
