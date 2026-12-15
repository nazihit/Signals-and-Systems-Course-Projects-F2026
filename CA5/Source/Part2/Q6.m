%% Q6 : Increasing the noise step by step
clc;
clear;
close all;

msg = 'signal';
sigma2_list = [0.0001 0.01 0.1 0.5 1 2 3 5 10 20];
nvar = length(sigma2_list);

for j = 1:nvar
    sigma = sqrt(sigma2_list(j));
    disp(['----- noise variance = ' num2str(sigma2_list(j)) ' -----'])
    for rate = [1 5]
        coded = freq_coding(msg, rate);
        received = coded + sigma * randn(1, length(coded));
        decoded = freq_decoding(received, rate);
        disp(['rate = ' num2str(rate) ' , decoded message: ' decoded])
    end
end
