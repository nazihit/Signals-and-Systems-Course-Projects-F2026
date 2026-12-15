%% Q6 : Adding noise with variance 0.0001 and decoding
clc;
clear;
close all;

fs = 100;
msg = 'signal';
sigma2 = 0.0001;
sigma = sqrt(sigma2);

for rate = 1:3
    coded = coding_amp(msg, rate);
    noise = sigma * randn(1, length(coded));
    received = coded + noise;
    decoded = decoding_amp(received, rate);

    disp(['rate = ' num2str(rate) ' , decoded message: ' decoded])

    figure;
    plot((0:length(received)-1)/fs, received);
    title(['Received signal , rate = ' num2str(rate)]);
end
