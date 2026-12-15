clear; 
clc; 
close all;

%% Exercise 1-1 : Mapset
chars  = ['a':'z', ' ', '.', ',', '!', '"', ';'];     
Mapset = cell(2, 32);
for k = 1:32
    Mapset{1, k} = chars(k);
    Mapset{2, k} = dec2bin(k - 1, 5);               
end

%% Image
img = imread('img.jpg');
if size(img, 3) == 3
    img = rgb2gray(img);
end

%% Block strategy
B = 5;          % block size
T = 1000;       % variance threshold (variance of the block with LSBs cleared)
strategy = [B T];

%% Exercise 1-3 : encode "signal;"
msg = 'signal;';
enc = coding(msg, img, Mapset, strategy);

figure('Name', 'Ex 1-3');
subplot(1, 3, 1); imshow(img);                          title('Original image');
subplot(1, 3, 2); imshow(enc);                          title(['Encoded image (' msg ')']);
subplot(1, 3, 3); imshow(abs(double(enc) - double(img)) * 255, [0 255]);
title('|Difference| x 255');
saveas(gcf, 'fig_compare.png');

fprintf('Pixels changed        : %d\n', nnz(enc ~= img));
fprintf('Max pixel difference  : %d gray level(s)\n', max(abs(double(enc(:)) - double(img(:)))));
fprintf('Selected blocks (T=%d): %d\n', T, size(selectBlocks(img, B, T), 1));

%% Exercise 1-4 : decode and check
decoded = decoding(enc, Mapset, strategy);
if strcmp([decoded ';'], msg)
    disp('Decoding test passed.');
else
    disp('Decoding test FAILED.');
end

