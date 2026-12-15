function coded = coding_amp(message, rate)

fs = 100;
load('Mapset.mat');

message = char(message);
message_len = length(message);

%% text to binary
binarymessage = '';
for i = 1:message_len
    ch = message(i);
    index = strcmp(ch, Mapset(1,:));
    binarymessage = [binarymessage Mapset{2,index}];
end
binarymessage_len = length(binarymessage);

if mod(binarymessage_len, rate) ~= 0
    error('Bit string length is not divisible by the rate');
end

%% binary string to signal
n = binarymessage_len / rate;
t = (0:fs-1)/fs;
Nlevel = 2^rate - 1;

coded = zeros(1, n*fs);
for k = 1:n
    bits = binarymessage((k-1)*rate+1 : k*rate);
    A = bin2dec(bits) / Nlevel;
    coded((k-1)*fs+1 : k*fs) = A * sin(2*pi*t);
end

end
