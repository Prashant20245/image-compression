%visualization/plot_comparision.m
function plot_comparison(original, reconstructed, figTitle)

figure('Name', figTitle, 'NumberTitle','off');

% Convert to double for computation
orig = double(original);
recon = double(reconstructed);

% Absolute Error
error_img = abs(orig - recon);

subplot(2,2,1)
imshow(uint8(original))
title('Original Image')

subplot(2,2,2)
imshow(uint8(reconstructed))
title('Reconstructed Image')

subplot(2,2,3)
imshow(error_img, [])
colorbar
title('Absolute Error Image')

subplot(2,2,4)
imshowpair(uint8(original), uint8(reconstructed), 'montage')
title('Original vs Reconstructed')

end
