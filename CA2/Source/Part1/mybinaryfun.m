function bw=mybinaryfun(picture,threshold)
% converts a gray image to a binary image:
% bigger than threshold -> 1 , otherwise -> 0

[rows,cols]=size(picture);
bw=zeros(rows,cols);

for i=1:rows
    for j=1:cols
        if picture(i,j)>threshold
            bw(i,j)=1;
        else
            bw(i,j)=0;
        end
    end
end

end
