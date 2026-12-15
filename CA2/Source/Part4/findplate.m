function [plate,box]=findplate(picture,verbose)
% finds the plate in the picture of the front (or the back) of a car and cuts it out
if nargin<2
    verbose=1;
end
if ~verbose
    oldvisible=get(0,'DefaultFigureVisible');
    oldfigures=findall(0,'Type','figure');
    set(0,'DefaultFigureVisible','off');
    cleanobj=onCleanup(@() quietcleanup(oldvisible,oldfigures));
end
[R0,C0,~]=size(picture);
% the width of all pictures is made 800
s=800/C0;
small=imresize(picture,[round(R0*s) 800]);
gray=rgb2gray(small);
%% METHOD 1: the blue strip
% The chromaticity (the share of every color in the sum of the colors) is used and not
% the brightness, so the blue is found in the dark and in the bright pictures too
d=double(small);
S=sum(d,3)+1e-6;
r=d(:,:,1)./S;
g=d(:,:,2)./S;
b=d(:,:,3)./S;
blue=b>0.5 & (b-max(r,g))>0.25 & S>90;
% the white words and the flag in the strip make holes, a closing with a vertical
% rectangle fills them
blue=imclose(blue,strel('rectangle',[17 5]));
[Lb,Nb]=bwlabel(blue);
pb=regionprops(Lb,'BoundingBox','Area');
bestcount=0;
sx=0;
sy=0;
sh=0;
for n=1:Nb
    bb=pb(n).BoundingBox;
    % the strip is taller than wide
    if pb(n).Area>=40 && bb(4)/bb(3)>=1 && bb(4)/bb(3)<=4.5
        h=bb(4);
        x0=max(1,round(bb(1)-0.1*h));
        x1=min(800,round(bb(1)+6.2*h));
        y0=max(1,round(bb(2)-0.25*h));
        y1=min(size(small,1),round(bb(2)+1.25*h));
        if x1-x0>3*h
            cnt=countchars(gray(y0:y1,x0:x1),h);
            if cnt>bestcount
                bestcount=cnt;
                sx=bb(1);
                sy=bb(2);
                sh=h;
            end
        end
    end
end
figure
if bestcount>=4
    % the box of the plate: it starts at the strip and it is about 6 times the height
    % of the strip wide. The vertical margin is big, so a tilted plate is not cut.
    % (the extra things in the box are removed in the next step, in readplate2)
    x1=max(1,sx-0.1*sh);
    x2=min(800,sx+6.0*sh);
    y1=max(1,sy-0.45*sh);
    y2=min(size(small,1),sy+1.45*sh);
    method=1;
else
    %% METHOD 2: the vertical edges
    % the characters are made of thick vertical strokes, so the plate has a lot of
    % vertical edges (Sobel filter)
    gx=imfilter(double(gray)/255,[-1 0 1;-2 0 2;-1 0 1],'replicate');
    E=abs(gx);
    E=E/max(E(:));
    bw=imbinarize(E,graythresh(E));
    % the edges of the characters are close to each other, so a closing with a wide
    % horizontal rectangle joins them. An opening removes the thin and small things
    bw=imclose(bw,strel('rectangle',[1 32]));
    bw=imopen(bw,strel('rectangle',[11 32]));
    bw=imfill(bw,'holes');
    % the plate is the biggest block that has the shape of the plate: the width is
    % 3.5 to 7 times the height, it does not touch the top of the picture and
    % it fills most of its bounding box (extent)
    [L,Ne]=bwlabel(bw);
    propied=regionprops(L,'BoundingBox','Area','Extent');
    best=0;
    bestarea=0;
    for n=1:Ne
        bb=propied(n).BoundingBox;
        ratio=bb(3)/bb(4);
        if ratio>3.5 && ratio<7 && bb(2)>1 && propied(n).Extent>0.5 && propied(n).Area>bestarea
            best=n;
            bestarea=propied(n).Area;
        end
    end
    if best==0
        error('The plate was not found in the picture');
    end
    bb=propied(best).BoundingBox;
    m=0.04*bb(3);
    x1=max(1,bb(1)-m);
    y1=max(1,bb(2)-m);
    x2=min(800,bb(1)+bb(3)+m);
    y2=min(size(small,1),bb(2)+bb(4)+m);
    method=2;
end
% cutting the plate from the ORIGINAL picture (not the small one)
box=[x1/s y1/s (x2-x1)/s (y2-y1)/s];
plate=imcrop(picture,box);
subplot(1,2,1)
imshow(picture)
rectangle('Position',box,'EdgeColor','r','LineWidth',3)
title(['plate in the picture (method ' num2str(method) ')'])
subplot(1,2,2)
imshow(plate)
title('cut plate')
end

function cnt=countchars(region,h)
% counts the objects of a region which look like a character of a plate:
% dark objects, not touching the border, with the height of 0.45 to 1 of the height h
t=graythresh(region);
bw=~imbinarize(region,t);
bw=imclearborder(bw);
[L,N]=bwlabel(bw);
pr=regionprops(L,'BoundingBox','Area');
cnt=0;
for n=1:N
    bb=pr(n).BoundingBox;
    if pr(n).Area>0.05*h*h && bb(4)>0.45*h && bb(4)<h && bb(3)<h
        cnt=cnt+1;
    end
end
end
