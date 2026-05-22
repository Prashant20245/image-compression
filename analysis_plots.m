clc;
clear;
close all;

addpath('modules');
addpath('metrics');
addpath('images');

%% LOAD IMAGE
original = read_image('cat.png');
img_p = preprocess(original);

%% SAVE ORIGINAL IMAGE (for size calculation)
imwrite(uint8(original), 'original.png');

%% WAVELET DECOMPOSITION
waveletLevel = 2;
coeffs = dwt_decompose(img_p, waveletLevel);

%% SINGLE QUANTIZATION STEP
quantStep = 5;

%% QUANTIZE
qcoeffs = quantize_coeffs(coeffs, quantStep);

%% ENCODE (symbolic JPEG2000 bitstream)
bitstream = encode_coeffs(qcoeffs);

%% DEQUANTIZE + RECONSTRUCT
recon = idwt_reconstruct(inverse_quantize(qcoeffs, quantStep));
recon = min(max(recon,0),255);

%% QUALITY METRIC
psnr_val = compute_psnr(original, recon);

%% COMPRESSION RATIO
compression_ratio = (numel(original) * 8) / length(bitstream);

%% IMAGE SIZE CALCULATION
orig_info = dir('original.png');
orig_size_kb = orig_info.bytes / 1024;

jpeg2000_size_kb = length(bitstream) / 8 / 1024;  % symbolic size

%% DISPLAY RESULTS
figure;
subplot(1,2,1), imshow(uint8(original)), title('Original');
subplot(1,2,2), imshow(uint8(recon)), title('JPEG2000 (Single Quant Step)');

fprintf('\n--- SINGLE QUANTIZATION JPEG2000 RESULTS ---\n');
fprintf('Quantization Step     : %d\n', quantStep);
fprintf('PSNR                  : %.2f dB\n', psnr_val);
fprintf('Compression Ratio     : %.2f : 1\n', compression_ratio);
fprintf('Original Image Size   : %.2f KB\n', orig_size_kb);
fprintf('JPEG2000 Image Size   : %.2f KB (symbolic)\n', jpeg2000_size_kb);
