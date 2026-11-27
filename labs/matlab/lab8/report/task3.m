
clc;
clear;
close all;

x = [1 2 3 4 5];
n = -2:2;

n0 = 1;
a = 2;
b = 0.5;

[x1,x2,x3,x4,n1,n2,n3,n4] = ...
    transform_signal(x,n,n0,a,b);

figure;

subplot(4,1,1);
stem(n1,x1,'filled');
title('x[n-n0]');
grid on;

subplot(4,1,2);
stem(n2,x2,'filled');
title('x[-n]');
grid on;

subplot(4,1,3);
stem(n3,x3,'filled');
title('x[an]');
grid on;

subplot(4,1,4);
stem(n4,x4,'filled');
title('x[bn]');
grid on;

