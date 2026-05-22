%modules/preprocess.m
function img_p = preprocess(img)
    % Level shifting (JPEG2000 standard)
    img_p = img - 128;
end
