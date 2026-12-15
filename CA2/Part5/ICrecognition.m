function boxes=ICrecognition(ICimage,PCBimage)
% finds the IC in the picture of a PCB and draws a rectangle around every IC
%% SETTINGS
scales=1.05.^(-10:10);      % sizes of the template (from 0.6 to 1.6 of its original size)
rotations=[0 180];          % the IC can be rotated 180 degrees
zlevel=4;                   
halfway=0.5;

%% GRAY PICTURES
if size(ICimage,3)>=3
    T=mygrayfun(ICimage(:,:,1:3));
else
    T=ICimage;
end
if size(PCBimage,3)>=3
    P=mygrayfun(PCBimage(:,:,1:3));
else
    P=PCBimage;
end
T=double(T);
P=double(P);

%% CORRELATION WITH EVERY SIZE AND ROTATION OF THE TEMPLATE
cands=zeros(0,7);           % every row: [correlation x y width height rotation scale]
hw=waitbar(0,'Looking for the ICs ...');
for i=1:length(scales)
    Ts=imresize(T,scales(i));
    [h,w]=size(Ts);
    if h<=size(P,1) && w<=size(P,2)
        for rot=rotations
            if rot==180
                Tr=rot90(Ts,2);
            else
                Tr=Ts;
            end
            C=mynormcorr2(P,Tr);
            m=mean(C(:));
            thr=max(m+zlevel*std(C(:)),m+halfway*(1-m));
            peaks=C>=thr;
            if any(peaks(:))
                [L,Ne]=mysegmentation(peaks);
                for n=1:Ne
                    [r,c]=find(L==n);
                    [best,k]=max(C(sub2ind(size(C),r,c)));
                    cands(end+1,:)=[best c(k) r(k) w h rot scales(i)];
                end
            end
        end
    end
    waitbar(i/length(scales),hw)
end
close(hw)

%% KEEPING THE BEST ONE OF THE CANDIDATES OF THE SAME IC
% (the best candidates first: a candidate whose center is inside a box which is already
% accepted, is the same IC)
cands=sortrows(cands,-1);
boxes=zeros(0,7);
for n=1:size(cands,1)
    cx=cands(n,2)+cands(n,4)/2;
    cy=cands(n,3)+cands(n,5)/2;
    same=0;
    for k=1:size(boxes,1)
        if cx>=boxes(k,1)-0.25*boxes(k,3) && cx<=boxes(k,1)+1.25*boxes(k,3) && ...
                cy>=boxes(k,2)-0.25*boxes(k,4) && cy<=boxes(k,2)+1.25*boxes(k,4)
            same=1;
        end
    end
    if same==0
        boxes(end+1,:)=[cands(n,2:7) cands(n,1)];
    end
end
boxes=boxes(:,[1 2 3 4 5 7 6]);     % [x y width height rotation correlation scale]

%% SHOWING THE RESULT
figure
subplot(2,2,1)
imshow(PCBimage)
title('PCB Image')
subplot(2,2,2)
imshow(ICimage)
title('IC Image')
subplot(2,2,[3 4])
imshow(PCBimage)
hold on
for n=1:size(boxes,1)
    rectangle('Position',[boxes(n,1)-0.5 boxes(n,2)-0.5 boxes(n,3) boxes(n,4)],'EdgeColor','b','LineWidth',2)
end
hold off
title('Matching Result')
fprintf('%d IC(s) found\n',size(boxes,1));
for n=1:size(boxes,1)
    fprintf('IC %d:  x = %d,  y = %d,  rotation = %d degrees,  correlation = %.3f\n', ...
        n,round(boxes(n,1)),round(boxes(n,2)),boxes(n,5),boxes(n,6));
end
end
