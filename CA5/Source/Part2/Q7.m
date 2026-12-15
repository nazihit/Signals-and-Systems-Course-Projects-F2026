%% Q7 : Largest noise variance tolerated
clc;
clear;
close all;

msg = 'signal';
sigma2_list = 0.25:0.25:6;
nvar = length(sigma2_list);
Ntrial = 200;
rates = [1 5];

%% probability of correct decoding for each variance
prob = zeros(2, nvar);
for r = 1:2
    rate = rates(r);
    coded = freq_coding(msg, rate);
    for j = 1:nvar
        sigma = sqrt(sigma2_list(j));
        ok = 0;
        for trial = 1:Ntrial
            received = coded + sigma * randn(1, length(coded));
            decoded = freq_decoding(received, rate);
            if strcmp(decoded, msg)
                ok = ok + 1;
            end
        end
        prob(r, j) = ok / Ntrial;
    end
end

%% largest variance before the probability drops under 0.95
for r = 1:2
    maxvar = 0;
    for j = 1:nvar
        if prob(r, j) >= 0.95
            maxvar = sigma2_list(j);
        else
            break
        end
    end
    disp(['rate = ' num2str(rates(r)) ' , max tolerated noise variance = ' num2str(maxvar)])
end

figure;
plot(sigma2_list, prob(1,:), '-o', 'LineWidth', 2);
hold on;
plot(sigma2_list, prob(2,:), '-s', 'LineWidth', 2);
plot([sigma2_list(1) sigma2_list(end)], [0.95 0.95], 'k--');
legend('rate 1', 'rate 5', '0.95');
xlabel('Noise variance');
ylabel('Probability of correct decoding');
set(gca, 'FontSize', 14, 'FontWeight', 'bold');
