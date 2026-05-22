%modules/idwt_reconstruct.m
function img = idwt_reconstruct(coeffs)

    level = length(coeffs) - 1;
    current = coeffs{end};

    for i = level:-1:1
        LH = coeffs{i}{1};
        HL = coeffs{i}{2};
        HH = coeffs{i}{3};
        current = idwt2(current, LH, HL, HH, 'haar');
    end

    img = current + 128; % Undo level shift
end
