%% CA1, Section 1
clear;
clc;
close all;

%% Problem 1: Scalar variables

a = 10;
b = 2.5 * 10^23;
c = 2 + 3*1i;
d = exp(1i * 2 * pi / 3);

%% Problem 2: Vector variables

aVec = [3.14 15 9 26];
bVec = [2.71; 8; 28; 182];
cVec = 5:-0.2:-5;
dVec = logspace(0, 1, 101);
eVec = 'Hello';

%% Problem 3: Matrix variables

aMat = 2 * ones(9, 9);
bMat = diag([1 2 3 4 5 4 3 2 1]);
cMat = reshape(1:100, 10, 10);
dMat = nan(3, 4);
eMat = [13 -1 5; -22 10 -87];
fMat = randi([-3, 3], 5, 3);

%% Problem 4: Scalar equations

x = 1 / (1 + exp(-(a - 15)/6));
y = (sqrt(a) + nthroot(b, 21))^pi;
z = log(real((c + d)*(c - d)) * sin(a*pi/3)) / (c*conj(c));

disp('Problem 4: scalar equation results');
disp(['x = ', num2str(x, '%.10f')]);
disp(['y = ', num2str(y, '%.10f')]);
disp(['z = ', num2str(z, '%.10f')]);

%% Problem 5: Matrix equations

xMat = (aVec * bVec) * (aMat^2);
yMat = bVec * aVec;
zMat = det(cMat) * (aMat * bMat).';

%% Problem 6: Common functions and indexing

cSum = sum(cMat);
eMean = mean(eMat, 2);
eMat(1, :) = [1 1 1];
cSub = cMat(2:9, 2:9);
lin = 1:20;
lin(2:2:end) = -lin(2:2:end);
r = rand(1, 5);
idx = find(r < 0.5);
r(idx) = 0;

%% Problem 7: Plot sine and cosine

t = linspace(0, 2*pi, 1000);
figure;
plot(t, sin(t), 'b-');
hold on;
plot(t, cos(t), 'r--');
xlabel('Time (s)');
ylabel('Function value');
title('Sin and Cos functions');
legend('Sin', 'Cos');
xlim([0 2*pi]);
ylim([-1.4 1.4]);
hold off;
