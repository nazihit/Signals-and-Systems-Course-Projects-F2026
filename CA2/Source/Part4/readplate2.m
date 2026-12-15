function final_output=readplate2(picture,verbose)
% reads the characters of an iranian plate (the work of part 2)
if nargin<2
    verbose=1;
end
if ~verbose
    oldvisible=get(0,'DefaultFigureVisible');
    oldfigures=findall(0,'Type','figure');
    set(0,'DefaultFigureVisible','off');
    cleanobj=onCleanup(@() quietcleanup(oldvisible,oldfigures));
end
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
% picture, so they are removed with imclearborder.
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
% of it, is a frame (not a character)
valid=[];
maxh=0;
for n=1:Ne
    bb=propied(n).BoundingBox;
    if bb(3)<0.3*cols && bb(4)<0.9*rows
        valid=[valid n];
        maxh=max(maxh,bb(4));
    end
end
% the characters have almost the same height, so the objects which are much
% shorter than the tallest one are not a character (the word "IRAN", the screws,
% the lock of the car, ...)
chars=[];
isshort=[];          % 1 for the objects which are short (they can be only a zero)
tops=[];
bottoms=[];
for n=valid
    bb=propied(n).BoundingBox;
    if bb(4)>=0.6*maxh
        chars=[chars n];
        isshort=[isshort 0];
        tops=[tops bb(2)];
        bottoms=[bottoms bb(2)+bb(4)];
    end
end
% The zero is a small diamond, so it is short too. A short object is a zero if
% (1) it is not too tiny, (2) its center is in the lower part of the line of the characters
% (the word "IRAN" is at the top of the plate) and (3) it is beside the characters,
% not inside the x range of one of them (a dot of a letter is always inside)
topline=median(tops);
bottomline=median(bottoms);
lineh=bottomline-topline;
for n=valid
    if ~any(chars==n)
        bb=propied(n).BoundingBox;
        cx=bb(1)+bb(3)/2;
        cy=bb(2)+bb(4)/2;
        inside=0;
        for k=chars
            bk=propied(k).BoundingBox;
            if cx>=bk(1) && cx<=bk(1)+bk(3)
                inside=1;
            end
        end
        if bb(4)>0.15*maxh && cy>topline+0.35*lineh && cy<bottomline+0.1*lineh && inside==0
            chars=[chars n];
            isshort=[isshort 1];
        end
    end
end
% sorting the characters from left to right
xs=zeros(1,length(chars));
for m=1:length(chars)
    xs(m)=propied(chars(m)).BoundingBox(1);
end
[~,order]=sort(xs);
chars=chars(order);
isshort=isshort(order);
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
if ~exist('TRAININGSET2.mat','file')
    error('TRAININGSET2.mat was not found. Run maketrainset2.m first (in this folder)');
end
load TRAININGSET2;
totalLetters=size(TRAIN,2);
zeroindex=find(strcmp(TRAIN(2,:),'0'));      % the template of the persian zero
figure
final_output='';
RO=zeros(Nc,totalLetters);     % correlation of every segment with every template
for m=1:Nc
    n=chars(m);
    [r,c]=find(L==n);
    Y=(L(min(r):max(r),min(c):max(c))==n);   % only the pixels of this object
    Y=imresize(Y,[42,24]);
    imshow(Y)
    if verbose
        pause(0.2)
    end
    ro=zeros(1,totalLetters);
    for k=1:totalLetters
        ro(k)=corr2(TRAIN{1,k},Y);
    end
    RO(m,:)=ro;
    if isshort(m)
        % a short object can be only the zero, so it is compared only with the template
        % of zero (a screw or a lock is also short, but it is not like a zero)
        if isempty(zeroindex)
            MAXRO=0;
            pos=1;
        else
            pos=zeroindex(1);
            MAXRO=ro(pos);
        end
        limit=0.6;
    else
        [MAXRO,pos]=max(ro);
        limit=0.45;
    end
    if MAXRO>limit
        out=TRAIN{2,pos};
        final_output=[final_output out ' '];
    end
    % checking the three best templates of this segment
    if verbose
        [sortedro,index]=sort(ro,'descend');
        fprintf('segment %d:  ',m);
        for j=1:3
            fprintf('%s = %.2f    ',TRAIN{2,index(j)},sortedro(j));
        end
        fprintf('\n');
    end
end
figure
imagesc(RO)
colorbar
xlabel('template')
ylabel('segment')
set(gca,'XTick',1:totalLetters,'XTickLabel',TRAIN(2,:))
end
