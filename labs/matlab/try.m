clc, clearvars, close all

x = linspace(0, 10, 100000);
y = sin(x)

h = plot(x, y, '*');
hold on
plot([0 10], [.8 .8])

