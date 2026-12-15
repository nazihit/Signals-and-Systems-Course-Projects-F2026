%% Test p2_4 with known synthetic data, both without and with noise
clear;
clc;
close all;

rng(1, 'twister'); % Make the noisy test.

% Choose known coefficients and create input samples.
alphaTrue = 1.7;
betaTrue = -0.8;
gammaTrue = 2.3;
xTest = linspace(-2, 2, 401)';

%% Test 1: Noiseless data
yClean = alphaTrue*xTest.^2 + betaTrue*xTest + gammaTrue;
[alphaClean, betaClean, gammaClean] = p2_4(xTest, yClean);

fprintf('TEST 1: NOISELESS DATA\n');
fprintf('True alpha = %.8f, estimated alpha = %.8f\n', alphaTrue, alphaClean);
fprintf('True beta  = %.8f, estimated beta  = %.8f\n', betaTrue, betaClean);
fprintf('True gamma = %.8f, estimated gamma = %.8f\n', gammaTrue, gammaClean);
fprintf('Maximum absolute y error = %.3e\n\n', ...
        max(abs(yClean - (alphaClean*xTest.^2 + betaClean*xTest + gammaClean))));

%% Test 2: Noisy data
noiseStd = 0.02;
noise = noiseStd * randn(size(xTest));
yNoisy = yClean + noise;
[alphaNoisy, betaNoisy, gammaNoisy] = p2_4(xTest, yNoisy);

fprintf('TEST 2: NOISY DATA (noise standard deviation = %.3f)\n', noiseStd);
fprintf('True alpha = %.8f, estimated alpha = %.8f\n', alphaTrue, alphaNoisy);
fprintf('True beta  = %.8f, estimated beta  = %.8f\n', betaTrue, betaNoisy);
fprintf('True gamma = %.8f, estimated gamma = %.8f\n', gammaTrue, gammaNoisy);
fprintf('Coefficient absolute errors: alpha %.6g, beta %.6g, gamma %.6g\n', ...
        abs(alphaNoisy-alphaTrue), abs(betaNoisy-betaTrue), ...
        abs(gammaNoisy-gammaTrue));

% Plot the noisy samples and the estimated curve.
xFit = linspace(min(xTest), max(xTest), 500)';
yFit = alphaNoisy*xFit.^2 + betaNoisy*xFit + gammaNoisy;

figure('Name', 'Testing p2_4 on noisy synthetic data');
plot(xTest, yNoisy, '.', 'DisplayName', 'Noisy synthetic data');
hold on;
plot(xFit, yFit, 'r-', 'LineWidth', 1.5, ...
     'DisplayName', 'Estimated quadratic');
plot(xFit, alphaTrue*xFit.^2 + betaTrue*xFit + gammaTrue, 'k--', ...
     'LineWidth', 1.5, 'DisplayName', 'True quadratic');
grid on;
xlabel('Input x');
ylabel('Output y');
title('Validation of p2\_4 with Synthetic Data');
legend('Location', 'best');
hold off;
