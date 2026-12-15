function output=myremoveobject(Picture,n)
% removes every object of the binary image Picture that has fewer than n pixels
% (similar to bwareaopen)

[L,Ne]=mysegmentation(Picture);
[rows,cols]=size(L);

% counting the pixels of each object
objsize=zeros(1,Ne);
for r=1:rows
    for c=1:cols
        if L(r,c)>0
            objsize(L(r,c))=objsize(L(r,c))+1;
        end
    end
end

% deleting the small objects
output=Picture;
for r=1:rows
    for c=1:cols
        if L(r,c)>0 && objsize(L(r,c))<n
            output(r,c)=0;
        end
    end
end

end
