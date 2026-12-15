clc;
close all;
clear;

%% SELECTING THE TEST DATA
[file,path]=uigetfile({'*.jpg;*.bmp;*.png;*.tif'},'Choose an image');
s=[path,file];
picture=imread(s);
figure
subplot(1,2,1)
imshow(picture)
% an iranian plate is about 4 times wider than its height
picture=imresize(picture,[150 600]);
subplot(1,2,2)
imshow(picture)
[rows,cols,~]=size(picture);

%% RGB2GRAY
picture=rgb2gray(picture);
figure
subplot(1,2,1)
imshow(picture)

%% THRESHOLDING and CONVERSION TO A BINARY IMAGE
threshold=graythresh(picture);
picture=~imbinarize(picture,threshold);    % characters become white (1)
subplot(1,2,2)
imshow(picture)

%% Removing the background
% the blue strip and the black lines around the plate touch the border of the
% picture, so they are removed with imclearborder. The small objects
% (screws, dots of the letters, ...) are removed with bwareaopen
figure
picture=imclearborder(picture);
subplot(1,2,1)
imshow(picture)
picture=bwareaopen(picture,200);
subplot(1,2,2)
imshow(picture)

%% Labeling connected components
[L,Ne]=bwlabel(picture);
propied=regionprops(L,'BoundingBox');

%% Finding the characters:
% an object which is wider than 30 percent of the picture, or taller than 90 percent
% of it, is a frame (not a character). The characters have almost the same height,
% so the objects which are much shorter than the tallest character are removed
% (the word "IRAN" which is written on the plate, ...)
maxh=0;
for n=1:Ne
    bb=propied(n).BoundingBox;
    if bb(3)<0.3*cols && bb(4)<0.9*rows
        maxh=max(maxh,bb(4));
    end
end
chars=[];
for n=1:Ne
    bb=propied(n).BoundingBox;
    if bb(3)<0.3*cols && bb(4)<0.9*rows && bb(4)>=0.5*maxh
        chars=[chars n];
    end
end
% sorting the characters from left to right
xs=zeros(1,length(chars));
for m=1:length(chars)
    xs(m)=propied(chars(m)).BoundingBox(1);
end
[~,order]=sort(xs);
chars=chars(order);
Nc=length(chars);
figure
imshow(picture)
hold on
for m=1:Nc
    rectangle('Position',propied(chars(m)).BoundingBox,'EdgeColor','g','LineWidth',2)
end
hold off

%% Decision Making
% Loading the mapset
load TRAININGSET2;
totalLetters=size(TRAIN,2);
figure
final_output='';
RO=zeros(Nc,totalLetters);     % correlation of every segment with every template
for m=1:Nc
    n=chars(m);
    [r,c]=find(L==n);
    Y=(L(min(r):max(r),min(c):max(c))==n);   % only the pixels of this object
    Y=imresize(Y,[42,24]);
    imshow(Y)
    pause(0.2)
    ro=zeros(1,totalLetters);
    for k=1:totalLetters
        ro(k)=corr2(TRAIN{1,k},Y);
    end
    RO(m,:)=ro;
    [MAXRO,pos]=max(ro);
    if MAXRO>.45
        out=TRAIN{2,pos};
        final_output=[final_output out ' '];
    end
    % checking the three best templates of this segment
    [sortedro,index]=sort(ro,'descend');
    fprintf('segment %d:  ',m);
    for j=1:3
        fprintf('%s = %.2f    ',TRAIN{2,index(j)},sortedro(j));
    end
    fprintf('\n');
end
figure
imagesc(RO)
colorbar
xlabel('template')
ylabel('segment')
set(gca,'XTick',1:totalLetters,'XTickLabel',TRAIN(2,:))

%% Printing the plate
disp(final_output)
file = fopen('number_Plate2.txt', 'wt');
fprintf(file,'%s\n',final_output);
fclose(file);
type('number_Plate2.txt')
