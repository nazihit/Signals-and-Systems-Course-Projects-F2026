clc;
close all;
clear;

%% SELECTING THE VIDEO
[file,path]=uigetfile({'*.mp4;*.avi;*.mov;*.mkv;*.m4v;*.wmv','Videos'},'Choose a video');
v=VideoReader([path,file]);
fps=v.FrameRate;
W=v.Width;
H=v.Height;
nframes=floor(v.Duration*fps);

%% SETTINGS
% All of them are relative to the size of the picture or to the frame rate
detwidth=480;                    
sc=min(1,detwidth/W);               % scale of the small picture
sw=round(W*sc);
sh=round(H*sc);
r1=max(1,round(0.004*sw));          
r2=max(2,round(0.02*sw));         
se1=strel('disk',r1);
se2=strel('disk',r2);
minarea=round(0.004*sw*sh);         % a car is bigger than 0.4 percent of the picture
maxmiss=round(0.5*fps);             % a car which is not seen for 0.5 second is lost
maxcoast=round(1.5*fps);            % a car inside a merged object (two cars which touch each other) goes on
                                    % with its velocity for at most 1.5 second
minlife=round(0.4*fps);             % a car is seen at least for 0.4 second
win=round(0.5*fps);                 % the speed is measured in a window of 0.5 second
K=5;                                

%% BACKGROUND
% The camera does not move, so the background is the median of some frames of the whole
nbg=min(40,nframes);
tbg=linspace(0,max(0,v.Duration-2/fps),nbg);
BG=zeros(sh,sw,nbg);
for k=1:nbg
    v.CurrentTime=tbg(k);
    f=readFrame(v);
    BG(:,:,k)=imresize(double(rgb2gray(f)),[sh sw]);
end
bg=median(BG,3);
figure
imshow(uint8(bg))
title('background')

%% PASS 1: DETECTION AND TRACKING OF THE CARS
emptyT=struct('active',1,'box',[0 0 0 0],'vel',[0 0],'miss',0,'coast',0,'frames',[],'obs',[], ...
    'boxes',zeros(0,4),'cropimg',{{}},'croparea',[],'cropframe',[]);
T=emptyT;
T(1)=[];                            
v.CurrentTime=0;
idx=0;
hw=waitbar(0,'Pass 1: finding and tracking the cars ...');
while hasFrame(v)
    frame=readFrame(v);
    idx=idx+1;
    % 1- moving objects: the difference of the frame and the background
    g=imresize(double(rgb2gray(frame)),[sh sw]);
    D=g-bg;
    D=abs(D-median(D(:)));          % a change of the light of the whole picture is removed
    % the noise of the video is measured in every frame, from the lower half of the values of D
    % (the pixels of the background, which are the most of the picture)
    lowpart=D(D<=median(D(:)));
    sigma=median(lowpart)/0.3186;   % median of the half normal distribution is 0.3186 * sigma for its lower half
    thr=max(5*sigma,0.04*255);      % the threshold depends on the noise of the video
    mask=D>thr;
    % the border is copied before the morphology, so the cars at the border are not cut
    pd=2*r2;
    mask=padarray(mask,[pd pd],'replicate');
    mask=imopen(mask,se1);
    mask=imclose(mask,se2);
    mask=imfill(mask,'holes');
    mask=mask(pd+1:end-pd,pd+1:end-pd);
    mask=bwareaopen(mask,minarea);
    [L,Ne]=bwlabel(mask);
    props=regionprops(L,'BoundingBox');
    detbox=zeros(Ne,4);
    for n=1:Ne
        detbox(n,:)=props(n).BoundingBox;
    end
    detcen=[detbox(:,1)+detbox(:,3)/2 detbox(:,2)+detbox(:,4)/2];
    % 2- the predicted box of every track (the place of its car, with its velocity)
    act=find([T.active]==1);
    na=length(act);
    pbox=zeros(na,4);
    for a=1:na
        t=act(a);
        v2=T(t).vel*(T(t).miss+T(t).coast+1);
        pbox(a,:)=[T(t).box(1)+v2(1) T(t).box(2)+v2(2) T(t).box(3) T(t).box(4)];
    end
    % Merged objects: when two cars touch each other in the picture, they make one object.
    % An object which contains (most of) the predicted boxes of two or more tracks is a
    % merged object. It is not used to update the tracks: every car inside it goes on
    % with its own velocity until the object is separated again.
    merged=zeros(1,Ne);
    coasting=zeros(1,na);
    for n=1:Ne
        mem=[];
        for a=1:na
            ix=max(0,min(pbox(a,1)+pbox(a,3),detbox(n,1)+detbox(n,3))-max(pbox(a,1),detbox(n,1)));
            iy=max(0,min(pbox(a,2)+pbox(a,4),detbox(n,2)+detbox(n,4))-max(pbox(a,2),detbox(n,2)));
            if ix*iy>=0.6*pbox(a,3)*pbox(a,4)
                mem(end+1)=a;
            end
        end
        if length(mem)>=2
            merged(n)=1;
            coasting(mem)=1;
        end
    end
    % matching the other objects with the other tracks: the nearest object (inside a gate)
    pairs=zeros(0,3);
    for a=1:na
        if coasting(a)==0
            pc=[pbox(a,1)+pbox(a,3)/2 pbox(a,2)+pbox(a,4)/2];
            gate=0.75*max(pbox(a,3),pbox(a,4));
            for n=1:Ne
                if merged(n)==0
                    dist=norm(pc-detcen(n,:));
                    if dist<gate
                        pairs(end+1,:)=[dist a n];
                    end
                end
            end
        end
    end
    matchedT=zeros(1,na);
    usedD=merged;                   % a merged object is not a new car
    if ~isempty(pairs)
        pairs=sortrows(pairs,1);    % the nearest pairs first
        for p=1:size(pairs,1)
            a=pairs(p,2);
            n=pairs(p,3);
            if matchedT(a)==0 && usedD(n)==0
                matchedT(a)=n;
                usedD(n)=1;
            end
        end
    end
    % 3- updating the tracks
    for a=1:na
        t=act(a);
        if coasting(a)==1
            % the car is inside a merged object: it goes on with its velocity
            T(t).box=pbox(a,:);
            T(t).coast=T(t).coast+1;
            T(t).miss=0;
            T(t).frames(end+1)=idx;
            T(t).boxes(end+1,:)=pbox(a,:)/sc;
            T(t).obs(end+1)=0;         % 0: this box is not measured
            if T(t).coast>maxcoast
                T(t).active=0;
            end
        elseif matchedT(a)>0
            n=matchedT(a);
            oldcen=[T(t).box(1)+T(t).box(3)/2 T(t).box(2)+T(t).box(4)/2];
            T(t).vel=0.6*T(t).vel+0.4*(detcen(n,:)-oldcen)/(T(t).miss+T(t).coast+1);
            T(t).box=detbox(n,:);
            T(t).miss=0;
            T(t).coast=0;
            fb=detbox(n,:)/sc;      % the box in the original size of the video
            T(t).frames(end+1)=idx;
            T(t).boxes(end+1,:)=fb;
            T(t).obs(end+1)=1;
            % keeping some pictures of this car for reading its plate: the biggest pictures
            % (the nearest to the camera), which are not cut by the border and are not
            % too close to each other in time
            touch=fb(1)<=2 || fb(2)<=2 || fb(1)+fb(3)>=W-2 || fb(2)+fb(4)>=H-2;
            area=fb(3)*fb(4);
            if ~touch
                okspace=isempty(T(t).cropframe) || min(abs(T(t).cropframe-idx))>=round(0.15*fps);
                x1=max(1,floor(fb(1)-0.05*fb(3)));
                y1=max(1,floor(fb(2)-0.05*fb(4)));
                x2=min(W,ceil(fb(1)+1.05*fb(3)));
                y2=min(H,ceil(fb(2)+1.05*fb(4)));
                if length(T(t).croparea)<K && okspace
                    T(t).cropimg{end+1}=frame(y1:y2,x1:x2,:);
                    T(t).croparea(end+1)=area;
                    T(t).cropframe(end+1)=idx;
                elseif length(T(t).croparea)>=K && okspace && area>min(T(t).croparea)
                    [~,m]=min(T(t).croparea);
                    T(t).cropimg{m}=frame(y1:y2,x1:x2,:);
                    T(t).croparea(m)=area;
                    T(t).cropframe(m)=idx;
                end
            end
        else
            T(t).miss=T(t).miss+1;
            if T(t).miss>maxmiss
                T(t).active=0;
            end
        end
    end
    % 4- a new track for every object which belongs to no track. The parts of a car which
    % are inside the box of an existing track are not a new car.
    act2=find([T.active]==1);
    for n=1:Ne
        if usedD(n)==0
            inside=0;
            for t=act2
                b=T(t).box;
                if detcen(n,1)>=b(1)-0.2*b(3) && detcen(n,1)<=b(1)+1.2*b(3) && ...
                        detcen(n,2)>=b(2)-0.2*b(4) && detcen(n,2)<=b(2)+1.2*b(4)
                    inside=1;
                end
            end
            if inside==0
                nt=emptyT;
                nt.box=detbox(n,:);
                nt.frames=idx;
                nt.obs=1;
                nt.boxes=detbox(n,:)/sc;
                T(end+1)=nt;
            end
        end
    end
    waitbar(min(1,idx/nframes),hw)
end
close(hw)

%% SELECTING THE REAL CARS
% a real car is seen for some time and it moves (the noise and the leaves of the trees
% do not move more than half of a car)
conf=[];
for t=1:length(T)
    bx=T(t).boxes;
    if sum(T(t).obs)>=minlife
        c=[bx(:,1)+bx(:,3)/2 bx(:,2)+bx(:,4)/2];
        if norm(c(end,:)-c(1,:))>=0.5*mean(bx(:,3))
            conf=[conf t];
        end
    end
end
fprintf('%d cars were found\n',length(conf));

%% READING THE PLATES (the functions of part 3, without any change)
% findplate and readplate2 are used with verbose=0 (they do not open any figure).
% A plate is read in every one of the saved pictures of the car, and the final plate is
% the most repeated characters: a character which is wrong in one picture is corrected by the others.
hw=waitbar(0,'Reading the plates ...');
for t=conf
    results={};
    for k=1:length(T(t).cropimg)
        try
            [plate,box]=findplate(T(t).cropimg{k},0);
            txt=strtrim(readplate2(plate,0));
            if ~isempty(txt)
                results{end+1}=txt;
            end
        catch
            % the plate was not found in this picture
        end
    end
    T(t).plate='?';
    if ~isempty(results)
        toks=cell(1,length(results));
        lens=zeros(1,length(results));
        for k=1:length(results)
            toks{k}=strsplit(results{k},' ');
            lens(k)=length(toks{k});
        end
        [ul,~,ic]=unique(lens);
        counts=accumarray(ic(:),1);
        [~,mi]=max(counts);
        Lbest=ul(mi);               % the most repeated number of characters
        sel=toks(lens==Lbest);
        final=cell(1,Lbest);
        for p=1:Lbest
            col=cell(1,length(sel));
            for k=1:length(sel)
                col{k}=sel{k}{p};
            end
            [uc,~,ic2]=unique(col);
            cnt=accumarray(ic2(:),1);
            [~,mj]=max(cnt);
            final{p}=uc{mj};
        end
        T(t).plate=strjoin(final,' ');
    end
    waitbar(find(conf==t)/length(conf),hw)
end
close(hw)

%% SPEED OF THE CARS (pixel per second)
% The speed is the slope of the line which is fitted to the places of the car in a window
% of 0.5 second. 
for t=conf
    fr=T(t).frames(:);
    bx=T(t).boxes;
    tl=bx(:,1)<=3;
    tp=bx(:,2)<=3;
    tr_=bx(:,1)+bx(:,3)>=W-3;
    tb=bx(:,2)+bx(:,4)>=H-3;
    ob=(T(t).obs(:)==1);           % only the measured boxes (not the boxes of the merged objects)
    good=~(tl|tp|tr_|tb) & ob;
    if any(good)
        Wm=median(bx(good,3));
        Hm=median(bx(good,4));
    else
        Wm=max(bx(:,3));
        Hm=max(bx(:,4));
    end
    cx=bx(:,1)+bx(:,3)/2;
    cy=bx(:,2)+bx(:,4)/2;
    k=tl & ~tr_;
    cx(k)=bx(k,1)+bx(k,3)-Wm/2;
    k=tr_ & ~tl;
    cx(k)=bx(k,1)+Wm/2;
    k=tp & ~tb;
    cy(k)=bx(k,2)+bx(k,4)-Hm/2;
    k=tb & ~tp;
    cy(k)=bx(k,2)+Hm/2;
    sp=nan(length(fr),1);
    for i=1:length(fr)
        j=find(abs(fr-fr(i))<=win/2 & ob);
        if length(j)>=3
            tt=fr(j)/fps;
            px=polyfit(tt,cx(j),1);
            py=polyfit(tt,cy(j),1);
            sp(i)=hypot(px(1),py(1));
        end
    end
    % values for every frame between the first and the last frame of the car
    full=(fr(1):fr(end))';
    T(t).dframes=[fr(1) fr(end)];
    T(t).dbox=movmean(interp1(fr,bx,full),5,1);     % smooth boxes
    ok=~isnan(sp);
    if sum(ok)>=2
        T(t).dspeed=interp1(fr(ok),sp(ok),full,'linear','extrap');
    else
        T(t).dspeed=nan(length(full),1);
    end
    T(t).meanspeed=mean(sp(ok));
end

%% PASS 2: PLAYING AND SAVING THE VIDEO
% a green box around every car, the speed beside the box, and the plate above it
try
    vw=VideoWriter('tracked_video','MPEG-4');
catch
    vw=VideoWriter('tracked_video','Motion JPEG AVI');
end
vw.FrameRate=fps;
open(vw);
fig=figure('Name','Tracking','NumberTitle','off');
scr=get(0,'ScreenSize');
sf=min(1,min(0.9*scr(3)/W,0.85*scr(4)/H));
set(fig,'Position',[30 50 round(W*sf) round(H*sf)]);
ax=axes('Parent',fig,'Position',[0 0 1 1]);
fs=max(9,round(0.028*H*sf));        % size of the font
v.CurrentTime=0;
idx=0;
hs={};              % handles of the boxes and texts of the previous frame
first=1;
size0=[];
while hasFrame(v)
    frame=readFrame(v);
    idx=idx+1;
    if first
        hI=imshow(frame,'Parent',ax);
        first=0;
    else
        set(hI,'CData',frame);
    end
    for q=1:length(hs)
        delete(hs{q});
    end
    hs={};
    for t=conf
        if idx>=T(t).dframes(1) && idx<=T(t).dframes(2)
            k=idx-T(t).dframes(1)+1;
            b=T(t).dbox(k,:);
            sp=T(t).dspeed(k);
            if all(~isnan(b)) && b(3)>0 && b(4)>0
                hs{end+1}=rectangle('Parent',ax,'Position',b,'EdgeColor','g','LineWidth',2);
                % the plate: above the box (inside the box if there is no place above it)
                if b(2)>3*fs/sf
                    hs{end+1}=text(b(1),b(2)-3,T(t).plate,'Parent',ax,'Color','y', ...
                        'FontSize',fs,'FontWeight','bold','BackgroundColor','k', ...
                        'VerticalAlignment','bottom','Interpreter','none');
                else
                    hs{end+1}=text(b(1),b(2)+3,T(t).plate,'Parent',ax,'Color','y', ...
                        'FontSize',fs,'FontWeight','bold','BackgroundColor','k', ...
                        'VerticalAlignment','top','Interpreter','none');
                end
                % the speed: beside the box (at the left side if there is no place at the right)
                if isnan(sp)
                    str='-- px/s';
                else
                    str=sprintf('%.0f px/s',sp);
                end
                if b(1)+b(3)+12*fs/sf<W
                    hs{end+1}=text(b(1)+b(3)+4,b(2)+b(4)/2,str,'Parent',ax,'Color','g', ...
                        'FontSize',fs,'FontWeight','bold','BackgroundColor','k', ...
                        'HorizontalAlignment','left','Interpreter','none');
                else
                    hs{end+1}=text(b(1)-4,b(2)+b(4)/2,str,'Parent',ax,'Color','g', ...
                        'FontSize',fs,'FontWeight','bold','BackgroundColor','k', ...
                        'HorizontalAlignment','right','Interpreter','none');
                end
            end
        end
    end
    drawnow
    F=getframe(fig);
    img=F.cdata;
    if isempty(size0)
        size0=size(img);
    end
    if size(img,1)~=size0(1) || size(img,2)~=size0(2)
        img=imresize(img,[size0(1) size0(2)]);
    end
    writeVideo(vw,img);
end
close(vw);

%% Printing the result
file=fopen('cars_result.txt','wt');
for t=conf
    resline=sprintf('car %d:  plate = %s   mean speed = %.0f px/s   (from %.2f s to %.2f s)', ...
        find(conf==t),T(t).plate,T(t).meanspeed,T(t).dframes(1)/fps,T(t).dframes(2)/fps);
    disp(resline)
    fprintf(file,'%s\n',resline);
end
fclose(file);
