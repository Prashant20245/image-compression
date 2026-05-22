clc;
clear;
close all;

addpath('modules');
addpath('metrics');
addpath('images');
addpath('visualization');

%% PARAMETERS
waveletLevel = 2;      % Multi-level DWT
quantStep = 500;        % Quantization step size

%% READ IMAGE
original = read_image('car.png');

%% PREPROCESS
img_p = preprocess(original);

%% DWT DECOMPOSITION
coeffs = dwt_decompose(img_p, waveletLevel);

%% QUANTIZATION
qcoeffs = quantize_coeffs(coeffs, quantStep);

%% ENCODING
bitstream = encode_coeffs(qcoeffs);

%% DECODING
decoded_coeffs = decode_coeffs(bitstream, qcoeffs);

%% INVERSE QUANTIZATION
recon_coeffs = inverse_quantize(decoded_coeffs, quantStep);

%% INVERSE DWT
reconstructed = idwt_reconstruct(recon_coeffs);

%% CLIP VALUES
reconstructed = min(max(reconstructed, 0), 255);

%% METRICS (COMPUTE FIRST)
mse_val  = compute_mse(original, reconstructed);
psnr_val = compute_psnr(original, reconstructed);
ssim_val = compute_ssim(original, reconstructed);

%% COMPRESSION RATIO
original_bits   = numel(original) * 8;
compressed_bits = length(bitstream);
compression_ratio = original_bits / compressed_bits;

%% DISPLAY METRICS (ONCE, CLEAN)
fprintf('\n--- JPEG2000 PERFORMANCE METRICS ---\n');
fprintf('MSE               = %.4f\n', mse_val);
fprintf('PSNR              = %.2f dB\n', psnr_val);
fprintf('SSIM              = %.4f\n', ssim_val);
fprintf('Compression Ratio = %.2f : 1\n', compression_ratio);

%% VISUAL COMPARISON
plot_comparison(original, reconstructed, ...
    'JPEG2000 Compression Result');

%% PIXEL PROFILE COMPARISON
midRow = round(size(original,1)/2);
plot_pixel_profile(original, reconstructed, midRow);
