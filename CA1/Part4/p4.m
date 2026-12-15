%% CA1, Section4
clear;
clc;
close all;

%% Exercise 4-1: Make vector from voice.wav
% Read the WAV file
[x, Fs] = audioread('voice.wav');

%% Exercise 4-2: Plot the audio
% Create the time axis in seconds.
t = (0:length(x)-1) / Fs;

% Plot the audio signal.
figure('Name', 'Part 4-1 - Plot audio');
plot(t, x);
grid on;
xlabel('Time(seconds)');
ylabel('Amplitude');
title('Recorded Voice Signal');

% Play the audio.
sound(x, Fs);
pause(length(x)/(Fs) + 0.5);

% Save the signal with the required name.
audiowrite('x.wav', x, Fs);

%% Exercise 4-3: Run for different speeds

speed = 0.5:0.1:2.0;

for i = 1:length(speed)
    p4_3(x, speed(i));
    pause(length(x)/(Fs*speed(i)) + 0.5);
end