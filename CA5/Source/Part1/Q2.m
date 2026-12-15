clc;
clear;
close all;

fs = 100;
tstart = 0;
tend = 1;
ts = 1/fs;
t = tstart:ts:tend-ts;
N = length(t);

x = cos(30*pi*t + pi/4);

% Part A : time domain
figure;
plot(t, x, 'LineWidth', 2);
xlim([0 1]);
ylim([-1.2 1.2]);
xlabel('Time (s)');
ylabel('Amplitude');
title('x_2(t) = cos(30\pit + \pi/4)');
set(gca, 'FontSize', 14, 'FontWeight', 'bold');

% Part B : magnitude in the Fourier domain
f = -fs/2 : fs/N : fs/2 - fs/N;
y = fftshift(fft(x));
y = y / max(abs(y));

figure;
plot(f, abs(y), 'LineWidth', 2);
xlim([-50 50]);
ylim([0 1.2]);
xlabel('Frequency (Hz)');
ylabel('Normalized magnitude');
title('Magnitude of the Fourier transform of x_2');
set(gca, 'FontSize', 14, 'FontWeight', 'bold');

% Part C : phase in the Fourier domain
tol = 1e-6;
y(abs(y) < tol) = 0;
theta = angle(y);

figure;
plot(f, theta/pi, 'LineWidth', 2);
xlim([-50 50]);
ylim([-0.5 0.5]);
xlabel('Frequency (Hz)');
ylabel('Phase / \pi');
title('Phase of the Fourier transform of x_2');
set(gca, 'FontSize', 14, 'FontWeight', 'bold');
