%% Q5 : make noise
clc;
clear;
close all;

n = randn(1,3000);

%% mean
m = mean(n)

%% variance
v = var(n)

%% Gaussian : histogram compared with the Gaussian pdf
figure;
histogram(n, 50, 'Normalization', 'pdf');
hold on;
x = -4:0.01:4;
plot(x, exp(-x.^2/2)/sqrt(2*pi), 'r', 'LineWidth', 2);
title('Histogram of randn(1,3000) and the Gaussian pdf');

%% Gaussian : 68-95-99.7 rule
p1 = sum(abs(n) < 1) / 3000     
p2 = sum(abs(n) < 2) / 3000     
p3 = sum(abs(n) < 3) / 3000

%% with more samples the mean and variance get closer to 0 and 1
big = randn(1,1000000);
m_big = mean(big)
v_big = var(big)
