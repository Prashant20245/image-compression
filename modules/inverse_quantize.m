%modules/inverse_quantize.m
function coeffs = inverse_quantize(qcoeffs, step)

    coeffs = qcoeffs;

    for i = 1:length(qcoeffs)
        if iscell(qcoeffs{i})
            for b = 1:3
                coeffs{i}{b} = qcoeffs{i}{b} * step;
            end
        else
            coeffs{i} = qcoeffs{i} * step;
        end
    end
end
