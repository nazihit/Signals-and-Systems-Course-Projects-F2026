clc;
clear;
close all;

mapfolder='Map set Farsi'; 
files=dir(mapfolder);
files([1,2])=[];

len=length(files);
TRAIN=cell(2,len);

figure
for i=1:len
    T=imread(fullfile(mapfolder,files(i).name));
    % some templates are RGB (jpg), some are already black and white (png)
    if size(T,3)==3
        T=rgb2gray(T);
    end
    if ~islogical(T)
        T=imbinarize(T,0.5);     % removes the jpg noise
    end
    % cutting the template around the character and making all of them the same size
    [r,c]=find(T);
    T=T(min(r):max(r),min(c):max(c));
    T=imresize(T,[42,24]);
    TRAIN{1,i}=T;

    [~,name]=fileparts(files(i).name);
    TRAIN{2,i}=name;
    subplot(5,5,i)
    imshow(T)
    title(name)
end
save TRAININGSET2 TRAIN ;
