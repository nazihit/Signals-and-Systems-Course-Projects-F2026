%% Q8 : Largest noise variance tolerated 
clc;
clear;
close all;

msg = 'signal';
sigma2_list = logspace(-3, 1, 41);
nvar = length(sigma2_list);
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

%% largest variance before the probability drops under 0.95
for rate = 1:3
    maxvar = 0;
    for j = 1:nvar
        if prob(rate, j) >= 0.95
            maxvar = sigma2_list(j);
        else
            break
        end
    end
    disp(['rate = ' num2str(rate) ' , max tolerated noise variance = ' num2str(maxvar)])
end

figure;
semilogx(sigma2_list, prob(1,:), '-o', 'LineWidth', 2);
hold on;
semilogx(sigma2_list, prob(2,:), '-s', 'LineWidth', 2);
semilogx(sigma2_list, prob(3,:), '-^', 'LineWidth', 2);
plot([sigma2_list(1) sigma2_list(end)], [0.95 0.95], 'k--');
legend('rate 1', 'rate 2', 'rate 3', '0.95');
xlabel('Noise variance');
ylabel('Probability of correct decoding');
set(gca, 'FontSize', 14, 'FontWeight', 'bold');
