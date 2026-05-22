%modules/quantize_coeffs.m
function qcoeffs = quantize_coeffs(coeffs, step)

    qcoeffs = coeffs;

    for i = 1:length(coeffs)-1
        for b = 1:3
            qcoeffs{i}{b} = round(coeffs{i}{b} / step);
        end
    end

    qcoeffs{end} = round(coeffs{end} / step);
end
