%% CA1, Section 2
clear;
clc;
close all;

%% Loading
if exist('p2.mat', 'file') ~= 2
    error('p2.mat was not found');
end

data = load('p2.mat');

if ~isfield(data, 'x') || ~isfield(data, 'y')
    disp('Variables stored in p2.mat:');
    disp(fieldnames(data));
    error('The file is expected to contain variables named x and y.');
end

x = data.x(:);
y = data.y(:);
t = (0:0.001:1)';

if numel(x) ~= numel(y)
    error('x and y must contain the same number of samples.');
end

if numel(x) ~= numel(t)
    error(['The assignment specifies t = 0:0.001:1, ' ...
           'but the loaded data length does not match.']);
end

%% Exercise 2-1: Plot x-t
figure('Name', 'Exercise 2-1: x(t)');
plot(t, x, 'LineWidth', 1.2);
grid on;
xlabel('Time t(s)');
ylabel('Input x(t)');
title('Input Signal x(t)');

%% Exercise 2-2: Plot y-t
figure('Name', 'Exercise 2-2: y(t)');
plot(t, y, 'LineWidth', 1.0);
grid on;
xlabel('Time t(s)');
ylabel('Output y(t)');
title('Measured Output Signal y(t)');

%% Exercise 2-3: Plot y-x
figure('Name', 'Exercise 2-3: y versus x');
plot(x, y, '.');
grid on;
xlabel('Input x');
ylabel('Output y');
title('Measured Relationship between y and x');

%% Exercise 2-4: Estimate the quadratic coefficients
[alpha, beta, gammaHat] = p2_4(x, y);

fprintf('\nLeast-squares estimates from p2.mat:\n');
fprintf('alpha = %.10g\n', alpha);
fprintf('beta  = %.10g\n', beta);
fprintf('gamma = %.10g (estimated constant term)\n', gammaHat);
fprintf('Estimated model: y = %.10g*x^2 + %.10g*x + %.10g\n', ...
        alpha, beta, gammaHat);

