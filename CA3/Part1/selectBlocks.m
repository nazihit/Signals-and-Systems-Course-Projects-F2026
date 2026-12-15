function [blocks, idx] = selectBlocks(img, B, T)

    base = bitand(img, uint8(254)); % clear the LSB
    [H, W] = size(img);
    nr = floor(H / B);                      
    nc = floor(W / B);

    [cc, rr] = meshgrid(1:B, 1:B);          
    rr = rr.';  cc = cc.';                  

    blocks = zeros(0, 2);
    idx    = zeros(0, 1);
    for r = 1:nr
        for c = 1:nc
            r0 = (r - 1) * B;
            c0 = (c - 1) * B;
            blk = double(base(r0 + (1:B), c0 + (1:B)));
            if var(blk(:)) > T
                blocks(end + 1, :) = [r c];                          
                idx = [idx; sub2ind([H W], r0 + rr(:), c0 + cc(:))]; 
            end
        end
    end
end
