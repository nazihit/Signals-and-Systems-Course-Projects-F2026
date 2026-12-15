function p4_3(x, speed)

    if ~isnumeric(x) || isempty(x) || ~isvector(x) || ~isreal(x)
        error('x must be a non-empty real numeric vector.');
    end
    if ~isnumeric(speed) || ~isscalar(speed) || ~isreal(speed) || ~isfinite(speed)
        error('speed must be a finite numeric scalar between 0.5 and 2.0.');
    end
    if speed < 0.5 || speed > 2.0
        error('speed must be between 0.5 and 2.0, inclusive.');
    end

    [~, Fs] = audioread('x.wav');
    sound(x, Fs * speed);
end
