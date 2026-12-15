function gray=mygrayfun(picture)
% converts a color (RGB) image to a gray image

R=double(picture(:,:,1));
G=double(picture(:,:,2));
B=double(picture(:,:,3));

gray=0.299*R+0.578*G+0.114*B;
gray=uint8(gray);

end
