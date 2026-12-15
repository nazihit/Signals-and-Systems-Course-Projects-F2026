%% Q3 : Plot of the coded message "signal" for rates 1, 2, 3
clc;
clear;
close all;

fs = 100;
msg = 'signal';

for rate = 1:3
    coded = coding_amp(msg, rate);
    t = (0:length(coded)-1) / fs;

    figure;
    plot(t, coded, 'LineWidth', 2);
    xlabel('Time (s)');
    ylabel('Amplitude');
    title(['Message signal , bit rate = ' num2str(rate)]);
    set(gca, 'FontSize', 14, 'FontWeight', 'bold');
end
