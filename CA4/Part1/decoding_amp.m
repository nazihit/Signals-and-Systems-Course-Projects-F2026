function message = decoding_amp(coded, rate)

fs = 100;
load('Mapset.mat');

Nlevel = 2^rate - 1;
t = (0:fs-1)/fs;
ref = 2*sin(2*pi*t);
n = length(coded) / fs;

%% correlation in each second to bits
bits = '';
for k = 1:n
    seg = coded((k-1)*fs+1 : k*fs);
    corr = 0.01 * sum(seg .* ref);
    level = round(corr * Nlevel);
    if level < 0
        level = 0;
    end
    if level > Nlevel
        level = Nlevel;
    end
    bits = [bits dec2bin(level, rate)];
end

%% bits to characters (5 bits for each character)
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
