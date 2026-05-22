function psnr_val = compute_psnr(original, reconstructed)
    psnr_val = psnr(uint8(reconstructed), uint8(original));
end
