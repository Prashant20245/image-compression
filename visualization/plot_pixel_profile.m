%visualization/plot_pixel_profile.m
function plot_pixel_profile(original, reconstructed, row)

orig = double(original(row,:));
recon = double(reconstructed(row,:));

figure('Name','Pixel Intensity Profile','NumberTitle','off');
plot(orig, 'LineWidth', 1.5)
hold on
plot(recon, '--', 'LineWidth', 1.5)
grid on

legend('Original','Reconstructed')
xlabel('Pixel Index')
ylabel('Intensity Value')
title(['Pixel Profile Comparison (Row ', num2str(row), ')'])

end
