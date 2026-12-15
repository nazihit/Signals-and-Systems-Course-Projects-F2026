clc;
clear;
close all;

fs = 20;
tstart = 0;
tend = 1;
ts = 1/fs;
t = tstart:ts:tend-ts;
N = length(t);
T = tend - tstart;

% frequency axis
f = -fs/2 : fs/N : fs/2 - fs/N;
df = fs/N;

% 5 Hz and 8 Hz
x1 = exp(1j*2*pi*5*t) + exp(1j*2*pi*8*t);
y1 = fftshift(fft(x1));
y1 = y1 / max(abs(y1));

% 5 Hz and 5.1 Hz
x2 = exp(1j*2*pi*5*t) + exp(1j*2*pi*5.1*t);
y2 = fftshift(fft(x2));
y2 = y2 / max(abs(y2));

% plot
figure;
subplot(2,1,1)
plot(f, abs(y1), 'LineWidth', 2);
xlim([-10 10]);
ylim([0 1.2]);
xlabel('Frequency (Hz)');
ylabel('Normalized magnitude');
title('x_1 : tones at 5 Hz and 8 Hz');
set(gca, 'FontSize', 14, 'FontWeight', 'bold');

subplot(2,1,2)
plot(f, abs(y2), 'LineWidth', 2);
xlim([-10 10]);
ylim([0 1.2]);
xlabel('Frequency (Hz)');
ylabel('Normalized magnitude');
title('x_2 : tones at 5 Hz and 5.1 Hz');
set(gca, 'FontSize', 14, 'FontWeight', 'bold');
