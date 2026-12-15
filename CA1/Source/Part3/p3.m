%% CA1, Section3
clear;
clc;
close all;

%% Excercise 3-1: Make and plot the transmitted signal
ts = 1e-9;  % Sampling interval (seconds)
T = 1e-5;   % Total observation time (seconds)
tau = 1e-6; % Pulse duration (seconds)

t = 0:ts:T;     

% Transmitted unit-amplitude rectangular pulse: 1 from 0 up to tau
tx = double((t >= 0) & (t < tau));

figure('Name', 'Part 3-1 - Transmitted signal');
plot(t * 1e6, tx, 'LineWidth', 1.5);
grid on;
xlim([0 T * 1e6]);
ylim([-0.1 1.2]);
xlabel('Time(microseconds)');
ylabel('Amplitude');
title('Transmitted radar pulse');

%% Excercise 3-2: Make and plot the received signal
R = 450;     % True distance (m)
alpha = 0.5; % Received pulse amplitude scaling factor
c = 3e8;     % Speed of light (m/s)

td_true = 2 * R / c;
rx_clean = alpha * double((t >= td_true) & (t < td_true + tau));

figure('Name', 'Part 3-2 - Received signal');
plot(t * 1e6, rx_clean, 'LineWidth', 1.5);
grid on;
xlim([0 T * 1e6]);
ylim([-0.1 0.65]);
xlabel('Time(microseconds)');
ylabel('Amplitude');
title('Received radar pulse (R = 450 m, alpha = 0.5)');

%% Exsercise 3-3: Estimate distance by correlation / template matching 
[R_hat, td_hat, corrVals] = p3_estimate_range(rx_clean, tx, ts, c);
rangeError = abs(R_hat - R);

fprintf('\n--- Part 3-3: Correlation estimate ---\n');
fprintf('True delay:      %.6f microseconds\n', td_true * 1e6);
fprintf('Estimated delay: %.6f microseconds\n', td_hat * 1e6);
fprintf('True range:      %.3f m\n', R);
fprintf('Estimated range: %.3f m\n', R_hat);
fprintf('Absolute error:  %.6f m\n', rangeError);

% Plot correlation values
delayCandidates = (0:numel(corrVals)-1) * ts;
figure('Name', 'Part 3-3 - Correlation');
plot(delayCandidates * 1e6, corrVals, 'LineWidth', 1.4);
hold on;
plot(td_hat * 1e6, max(corrVals), 'ro', 'MarkerFaceColor', 'r');
grid on;
xlabel('Candidate delay (\mus)');
ylabel('Correlation value');
title('Template matching: correlation peak');
legend('Correlation', 'Estimated delay', 'Location', 'best');

%% Exercise 3-4: Repeat the range estimation with increasing noise levels
rng(1);                           % Make the experiment reproducible
noiseStdList = 0:0.25:5;          % Noise standard deviation
noisePowerList = noiseStdList.^2; % Variance of zero-mean unit-variance Gaussian noise
numTrials = 100;

%initialization
meanAbsError = zeros(size(noiseStdList));
successRate = zeros(size(noiseStdList));

for i = 1 : numel(noiseStdList)
     errors = zeros(numTrials, 1);

     for j = 1 : numTrials
         noise = noiseStdList(i) * randn(size(rx_clean));
         rx_noisy = rx_clean + noise;

         R_hat = p3_estimate_range(rx_noisy, tx, ts, c);
         errors(j) = abs(R_hat - R);
     end

     meanAbsError(i) = mean(errors);
     successRate(i) = 100 * mean(errors < 10);
end

% Plot mean absolute range error versus noise power
figure('Name', 'Part 3-4 - Mean error versus noise power');
plot(noisePowerList, meanAbsError, 'o-');
hold on;
plot([noisePowerList(1) noisePowerList(end)], [10 10], 'r--');
grid on;
xlabel('Noise power');
ylabel('Mean absolute error (m)');
title('Mean error versus noise power');
legend('Mean error', '10 meter limit');

% Plot the percentage of estimates whose error is below 10 m
figure('Name', 'Part 3-4 - Successful estimates');
plot(noisePowerList, successRate, 'o-');
grid on;
ylim([0 100]);
xlabel('Noise power');
ylabel('Successful estimates (%)');
title('Percentage of successful estimates');

% Print the results table to the Command Window
fprintf('\n--- Part 3-4: Noise experiment (%d trials per level) ---\n', numTrials);
fprintf(' sigma     noisePower     meanAbsError(m)     success(%%)\n');
for i = 1:numel(noiseStdList)
    fprintf('%6.2f    %10.4f       %10.3f        %6.1f\n', ...
        noiseStdList(i), noisePowerList(i), meanAbsError(i), successRate(i));
end
