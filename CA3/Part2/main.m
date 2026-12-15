clear;
clc; 
close all;

img = imread('img.jpg'); % gray image
if size(img, 3) == 3
    img = rgb2gray(img);
end

key = uint16(bin2dec('1011011001110001')); % any 16-bit key

scrambled = xorImage(img, key);
recovered = xorImage(scrambled, key);  

figure;
subplot(1, 3, 1); imshow(img);       title('Original');
subplot(1, 3, 2); imshow(scrambled); title('Scrambled');
subplot(1, 3, 3); imshow(recovered); title('Recovered');
saveas(gcf, 'fig_part2.png');

if isequal(img, recovered)
    disp('Recovered image is identical to the original.');
else
    disp('Recovery FAILED.');
end
