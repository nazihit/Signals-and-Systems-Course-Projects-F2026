function [R_hat, td_hat, corrVals] = p3_estimate_range(rx, tx, ts, c)
% Estimate round-trip delay and range for the unit rectangular pulse.

    if nargin ~= 4
        error('Usage: [R_hat, td_hat, corrVals] = p3_estimate_range(rx, tx, ts, c)');
    end

    % Convert inputs into row vectors
    rx = rx(:).';
    tx = tx(:).';

    % Find the number of samples in the nonzero transmitted pulse
    L = find(tx ~= 0, 1, 'last');
    if isempty(L)
        error('The transmitted template must contain a nonzero pulse.');
    end
    if L > numel(rx)
        error('The received signal is shorter than the transmitted pulse.');
    end

    % For a unit rectangular pulse, correlation at each delay is the sum
    % of L consecutive received samples. Cumulative sums make this fast.
    cumulativeRx = [0, cumsum(rx)];
    corrVals = cumulativeRx(L + 1:end) - cumulativeRx(1:end - L);

    % The first correlation value corresponds to zero delay
    [~, peakIndex] = max(corrVals);
    td_hat = (peakIndex - 1) * ts;

    % Radar measures round-trip time, so range is c * delay / 2
    R_hat = c * td_hat / 2;
end
