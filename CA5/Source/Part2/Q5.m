%% Q5 : Adding noise with variance 0.0001 and decoding
clc;
clear;
close all;

msg = 'signal';
sigma2 = 0.0001;
sigma = sqrt(sigma2);

for rate = [1 5]
    coded = freq_coding(msg, rate);
    noise = sigma * randn(1, length(coded));
    received = coded + noise;
    decoded = freq_decoding(received, rate);
    disp(['rate = ' num2str(rate) ' , decoded message: ' decoded])
end
