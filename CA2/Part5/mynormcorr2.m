function C=mynormcorr2(I,T)
% normalized correlation of the template T with every window of the image I

I=double(I);
T=double(T);
[h,w]=size(T);
numerator=filter2(T,I,'valid');                      % sum of x.*y for every window
energyI=conv2(ones(h,1),ones(1,w),I.^2,'valid');     % sum of x.^2 for every window
energyT=sum(T(:).^2);                                % sum of y.^2
C=numerator./sqrt(max(energyI,eps)*energyT);
end
