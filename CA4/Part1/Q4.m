%% Q4 : Testing decoding_amp
clc;
clear;
close all;

msg = 'signal';
for rate = 1:3
    coded = coding_amp(msg, rate);
    decoded = decoding_amp(coded, rate);
    disp(['rate = ' num2str(rate) ' , decoded message: ' decoded])
end
