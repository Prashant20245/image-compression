function mse_val = compute_mse(original, reconstructed)
    mse_val = immse(uint8(reconstructed), uint8(original));
end
