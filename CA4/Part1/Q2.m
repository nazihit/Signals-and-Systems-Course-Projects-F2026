%% Q2 : Testing coding_amp on the message "bc"
clc;
clear;
close all;

fs = 100;
msg = 'bc';

%% rate = 1 : expected amplitudes 0 0 0 0 1 0 0 0 1 0
coded1 = coding_amp(msg, 1);
for k = 1:10
    amp1(k) = max(abs(coded1((k-1)*fs+1 : k*fs)));
end
amp1

%% rate = 2 : expected amplitudes 0 0 0.6667 0 0.6667
coded2 = coding_amp(msg, 2);
for k = 1:5
    amp2(k) = max(abs(coded2((k-1)*fs+1 : k*fs)));
end
amp2

%% plot
figure;
subplot(2,1,1)
plot((0:length(coded1)-1)/fs, coded1)
title('bc , rate = 1')
subplot(2,1,2)
plot((0:length(coded2)-1)/fs, coded2)
title('bc , rate = 2')
