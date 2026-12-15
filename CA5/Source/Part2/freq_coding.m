function coded = freq_coding(message, rate)

fs = 100;
load('Mapset.mat');

if rate < 1 || rate > 5
    error('Bit rate must be between 1 and 5');
end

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
freqs = freq_table(rate);

coded = zeros(1, n*fs);
for k = 1:n
    bits = binarymessage((k-1)*rate+1 : k*rate);
    f = freqs(bin2dec(bits) + 1);
    coded((k-1)*fs+1 : k*fs) = sin(2*pi*f*t);
end

end
