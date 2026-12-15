clc;
clear;
close all;

files=dir('Map Set');
files([1,2])=[];

len=length(files);
TRAIN=cell(2,len);
count=0;

figure
for i=1:len
    ch=files(i).name(1);
    % a plate has only digits and capital letters, so small letters are not used
    if (ch>='0' && ch<='9') || (ch>='A' && ch<='Z')
        T=imread(fullfile('Map Set',files(i).name));
        % some templates are RGB (jpg), some are already black and white (png)
        if size(T,3)==3
            T=mygrayfun(T);
        end
        if ~islogical(T)
            T=mybinaryfun(T,128);   % removes the jpg noise
        end
        T=logical(T);
        % cutting the template around the character and making all of them the same size
        [r,c]=find(T);
        T=T(min(r):max(r),min(c):max(c));
        T=imresize(T,[42,24]);
        count=count+1;
        TRAIN{1,count}=T;
        TRAIN{2,count}=ch;
        subplot(6,7,count)
        imshow(T)
        title(ch)
    end
end
TRAIN=TRAIN(:,1:count);
disp(count)      % it must be 36 (10 digits + 26 capital letters)
save TRAININGSET TRAIN ;