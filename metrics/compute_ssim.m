function ssim_val = compute_ssim(original, reconstructed)
    ssim_val = ssim(uint8(reconstructed), uint8(original));
end
