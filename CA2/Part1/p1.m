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
picture=imresize(picture,[300 500]);
subplot(1,2,2)
imshow(picture)

%% RGB2GRAY
picture=mygrayfun(picture);
figure
subplot(1,2,1)
imshow(picture)

%% THRESHOLDING and CONVERSION TO A BINARY IMAGE
threshold=100;                  % gray levels are between 0 and 255
picture=~mybinaryfun(picture,threshold);   % characters become white (1)
subplot(1,2,2)
imshow(picture)

%% Removing the small objects (noise, screw, ...)
% (n is small, because a narrow character like 1 has not many pixels)
figure
picture=myremoveobject(picture,200);
imshow(picture)

%% Labeling connected components
[L,Ne]=mysegmentation(picture);
propied=regionprops(L,'BoundingBox');

%% Finding the frame of the plate:
% the frame is the object with the biggest bounding box, BUT only if this box
% is really big (more than half of the picture in width and in height).
% Otherwise the plate has no clear frame and the biggest object is just a character.
framearea=0;
framenum=1;
for n=1:Ne
    bb=propied(n).BoundingBox;
    if bb(3)*bb(4)>framearea
        framearea=bb(3)*bb(4);
        framenum=n;
    end
end
bb=propied(framenum).BoundingBox;
framefound=(bb(3)>0.5*500 && bb(4)>0.5*300);
figure
imshow(picture)
hold on
for n=1:Ne
    rectangle('Position',propied(n).BoundingBox,'EdgeColor','g','LineWidth',2)
end
if framefound
    rectangle('Position',propied(framenum).BoundingBox,'EdgeColor','r','LineWidth',3)
end
hold off

%% Cutting the plate out of the picture and removing the frame lines
if framefound
    [r,c]=find(L==framenum);
    picture2=picture(min(r):max(r),min(c):max(c));
    Lframe=L(min(r):max(r),min(c):max(c));
    picture2(Lframe==framenum)=0;
else
    picture2=picture;
end
figure
imshow(picture2)

%% Labeling the characters
[L2,Ne2]=mysegmentation(picture2);
propied2=regionprops(L2,'BoundingBox');

%% the characters of a plate have almost the same height,
% so the objects which are much shorter than the tallest object are not a character
maxh=0;
for n=1:Ne2
    maxh=max(maxh,propied2(n).BoundingBox(4));
end
chars=[];
for n=1:Ne2
    if propied2(n).BoundingBox(4)>=0.5*maxh
        chars=[chars n];
    end
end
Nc=length(chars);
figure
imshow(picture2)
hold on
for m=1:Nc
    rectangle('Position',propied2(chars(m)).BoundingBox,'EdgeColor','g','LineWidth',2)
end
hold off

%% Decision Making
% Loading the mapset
load TRAININGSET;
totalLetters=size(TRAIN,2);
figure
final_output=[];
RO=zeros(Nc,totalLetters);     % correlation of every segment with every template
for m=1:Nc
    n=chars(m);
    [r,c]=find(L2==n);
    Y=(L2(min(r):max(r),min(c):max(c))==n);   % only the pixels of this object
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
        out=cell2mat(TRAIN(2,pos));
        final_output=[final_output out];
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
file = fopen('number_Plate.txt', 'wt');
fprintf(file,'%s\n',final_output);
fclose(file);
type('number_Plate.txt')
