%modules/decode_coeffs.m
function coeffs = decode_coeffs(bitstream, ref_coeffs)

    coeffs = ref_coeffs;
    idx = 1;

    for i = 1:length(ref_coeffs)
        if iscell(ref_coeffs{i})
            for b = 1:3
                sz = size(ref_coeffs{i}{b});
                n = numel(ref_coeffs{i}{b});
                coeffs{i}{b} = reshape(bitstream(idx:idx+n-1), sz);
                idx = idx + n;
            end
        else
            sz = size(ref_coeffs{i});
            n = numel(ref_coeffs{i});
            coeffs{i} = reshape(bitstream(idx:idx+n-1), sz);
            idx = idx + n;
        end
    end
end
