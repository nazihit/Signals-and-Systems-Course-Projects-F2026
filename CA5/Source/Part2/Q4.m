%% Q4 : Testing freq_decoding
clc;
clear;
close all;

msg = 'signal';
for rate = [1 5]
    coded = freq_coding(msg, rate);
    decoded = freq_decoding(coded, rate);
    disp(['rate = ' num2str(rate) ' , decoded message: ' decoded])
end
