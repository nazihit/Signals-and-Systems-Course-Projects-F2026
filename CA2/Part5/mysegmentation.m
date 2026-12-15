function [L,Ne]=mysegmentation(picture)
% labels the connected objects of a binary image (similar to bwlabel)
% L  : image of labels (0 is background, 1 is the first object, ...)
% Ne : number of objects
% the image is scanned column by column, so objects are numbered from left to right
[rows,cols]=size(picture);
L=zeros(rows,cols);
Ne=0;
% a list of the pixels of the current object whose neighbours are not checked yet
stackr=zeros(1,rows*cols);
stackc=zeros(1,rows*cols);
for c=1:cols
    for r=1:rows
        % a white pixel without label: a new object starts here
        if picture(r,c)==1 && L(r,c)==0
            Ne=Ne+1;
            L(r,c)=Ne;
            top=1;
            stackr(1)=r;
            stackc(1)=c;
            % growing the object: every white neighbour gets the same label
            while top>0
                cr=stackr(top);
                cc=stackc(top);
                top=top-1;
                for dr=-1:1
                    for dc=-1:1
                        nr=cr+dr;
                        nc=cc+dc;
                        if nr>=1 && nr<=rows && nc>=1 && nc<=cols
                            if picture(nr,nc)==1 && L(nr,nc)==0
                                L(nr,nc)=Ne;
                                top=top+1;
                                stackr(top)=nr;
                                stackc(top)=nc;
                            end
                        end
                    end
                end
            end
        end
    end
end
end
