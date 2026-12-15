clc;
clear;
close all;

fs = 50;
tstart = -1;
tend = 1;
ts = 1/fs;
t = tstart:ts:tend-ts;
N = length(t);

x = cos(10*pi*t);

% Part A : time domain
figure;
plot(t, x, 'LineWidth', 2);
xlim([-1 1]);
ylim([-1.2 1.2]);
xlabel('Time (s)');
ylabel('Amplitude');
title('x_1(t) = cos(10\pit)');
set(gca, 'FontSize', 14, 'FontWeight', 'bold');

% Part B : magnitude in the Fourier domain
f = -fs/2 : fs/N : fs/2 - fs/N;
y = fftshift(fft(x));
y = y / max(abs(y));

figure;
plot(f, abs(y), 'LineWidth', 2);
xlim([-25 25]);
ylim([0 1.2]);
xlabel('Frequency (Hz)');
ylabel('Normalized magnitude');
title('Magnitude of the Fourier transform of x_1');
set(gca, 'FontSize', 14, 'FontWeight', 'bold');
