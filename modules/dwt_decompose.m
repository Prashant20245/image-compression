%modules/dwt_decompose.m
function coeffs = dwt_decompose(img, level)

    coeffs = cell(level+1,1);
    current = img;

    for i = 1:level
        [LL, LH, HL, HH] = dwt2(current, 'haar');
        coeffs{i} = {LH, HL, HH};
        current = LL;
    end

    coeffs{level+1} = current; % Final LL band
end
