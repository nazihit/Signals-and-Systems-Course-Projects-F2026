function [alpha, beta, gammaHat] = p2_4(x, y)
%   [alpha, beta, gammaHat] = p2_4(x, y) returns the coefficients alpha and
%   beta and gammaHat in y ~= alpha*x.^2 + beta*x + gamma.

    if nargin ~= 2
        error('p2_4 requires exactly two inputs: x and y.');
    end

    if ~isnumeric(x) || ~isnumeric(y) || ~isvector(x) || ~isvector(y)
        error('x and y must be numeric vectors.');
    end

    if isempty(x) || isempty(y)
        error('x and y must not be empty.');
    end

    % Convert both inputs to column
    x = x(:);
    y = y(:);

    if numel(x) ~= numel(y)
        error('x and y must contain the same number of samples.');
    end

    if any(~isfinite(x)) || any(~isfinite(y))
        error('x and y must contain only finite numerical values.');
    end

    % At least three independent samples are needed to estimate
    % alpha, beta, and gamma.
    if numel(x) < 3
        error('At least three samples are required.');
    end

    % Least-squares model: y ~= alpha*x^2 + beta*x + gamma.
    A = [x.^2, x, ones(size(x))];

    if rank(A) < 3
        error(['The quadratic coefficients cannot be uniquely estimated. ' ...
               'Use data containing at least three distinct x values.']);
    end

    coefficients = A \ y;

    alpha = coefficients(1);
    beta = coefficients(2);
    gammaHat = coefficients(3);
end
