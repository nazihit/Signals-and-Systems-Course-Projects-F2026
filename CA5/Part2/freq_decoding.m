function message = freq_decoding(coded, rate)

fs = 100;
load('Mapset.mat');
freqs = freq_table(rate);
nfreq = length(freqs);
n = length(coded) / fs;

%% fft in each second to bits
bits = '';
for k = 1:n
    seg = coded((k-1)*fs+1 : k*fs);
    N = length(seg);
    f = -fs/2 : fs/N : fs/2 - fs/N;
    y = fftshift(fft(seg));

    mags = zeros(1, nfreq);
    for i = 1:nfreq
        idx = find(f == freqs(i));
        mags(i) = abs(y(idx));
    end
    % the largest one is the main frequency
    [m, best] = max(mags);
    bits = [bits dec2bin(best-1, rate)];
end

%% bits to characters
message = '';
nchar = length(bits) / 5;
for i = 1:nchar
    characterbin = zeros(1,5);
    for cont = 1:5
        characterbin(cont) = str2double(bits(5*(i-1)+cont));
    end
    num = sum(characterbin .* (2.^(4:-1:0))) + 1;
    message = [message Mapset{1,num}];
end

end
