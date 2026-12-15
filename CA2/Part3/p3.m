clc;
close all;
clear;

%% SELECTING THE TEST DATA
[file,path]=uigetfile({'*.jpg;*.bmp;*.png;*.tif'},'Choose an image');
s=[path,file];
picture=imread(s);
if size(picture,3)==4
    picture=picture(:,:,1:3);    
end

%% FINDING THE PLATE IN THE PICTURE OF THE CAR
[plate,box]=findplate(picture);

%% READING THE PLATE
final_output=readplate2(plate);

%% Printing the plate
disp(final_output)
file = fopen('number_Plate3.txt','w','n','UTF-8'); 
fprintf(file,'%s\n',final_output);
fclose(file);
type('number_Plate3.txt')
