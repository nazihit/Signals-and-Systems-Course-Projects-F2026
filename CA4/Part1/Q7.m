%% Q7 : Increasing the noise
clc;
clear;
close all;

msg = 'signal';
sigma2_list = [0.0001 0.001 0.01 0.03 0.05 0.1 0.2 0.5 1 2 5];
nvar = length(sigma2_list);

%% Part A
for j = 1:nvar
    sigma = sqrt(sigma2_list(j));
    disp(['----- noise variance = ' num2str(sigma2_list(j)) ' -----'])
    for rate = 1:3
        coded = coding_amp(msg, rate);
        received = coded + sigma * randn(1, length(coded));
        decoded = decoding_amp(received, rate);
        disp(['rate = ' num2str(rate) ' , decoded message: ' decoded])
    end
end

%% Part B
Ntrial = 200;
prob = zeros(3, nvar);
for rate = 1:3
    coded = coding_amp(msg, rate);
    for j = 1:nvar
        sigma = sqrt(sigma2_list(j));
        ok = 0;
        for trial = 1:Ntrial
            received = coded + sigma * randn(1, length(coded));
            decoded = decoding_amp(received, rate);
            if strcmp(decoded, msg)
                ok = ok + 1;
            end
        end
        prob(rate, j) = ok / Ntrial;
    end
end

result = [sigma2_list' prob']

figure;
semilogx(sigma2_list, prob(1,:), '-o', 'LineWidth', 2);
hold on;
semilogx(sigma2_list, prob(2,:), '-s', 'LineWidth', 2);
semilogx(sigma2_list, prob(3,:), '-^', 'LineWidth', 2);
legend('rate 1', 'rate 2', 'rate 3');
xlabel('Noise variance');
ylabel('Probability of correct decoding');
set(gca, 'FontSize', 14, 'FontWeight', 'bold');
