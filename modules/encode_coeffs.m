%modules/encode_coeffs.m
function bitstream = encode_coeffs(qcoeffs)

    bitstream = [];

    for i = 1:length(qcoeffs)
        if iscell(qcoeffs{i})
            for b = 1:3
                bitstream = [bitstream; qcoeffs{i}{b}(:)];
            end
        else
            bitstream = [bitstream; qcoeffs{i}(:)];
        end
    end
end
