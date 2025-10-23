function SimpleColorDetection()
clc;
clear;
close all;
workspace;

[filename, filepath] = uigetfile('*.*', 'Select Your Image');
end
if isequal(filename, 0)
disp('User canceled image selection.');
return;
end
fullImageFileName = fullfile(filepath, filename);
rgbImage = imread(fullImageFileName);

if ndims(rgbImage) == 2
rgbImage = ind2rgb(rgbImage, gray(256));
end

figure('Name', 'Color Detection');
subplot(3, 4, 1);
imshow(rgbImage);
title('Original Image');

redBand = rgbImage(:, :, 1);
greenBand = rgbImage(:, :, 2);
blueBand = rgbImage(:, :, 3);

subplot(3, 4, 2);
imshow(redBand);
title('Red Channel');
subplot(3, 4, 3);
imshow(greenBand);
title('Green Channel');
subplot(3, 4, 4);
imshow(blueBand);
title('Blue Channel');

subplot(3, 4, 5);
histogram(redBand, 'FaceColor', 'r');
title('Red Histogram');
subplot(3, 4, 6);
histogram(greenBand, 'FaceColor', 'g');
title('Green Histogram');
subplot(3, 4, 7);
histogram(blueBand, 'FaceColor', 'b');
title('Blue Histogram');

redThreshold = [85, 255];
greenThreshold = [0, 70];
blueThreshold = [0, 90];

redMask = redBand >= redThreshold(1) & redBand <= redThreshold(2);
greenMask = greenBand >= greenThreshold(1) & greenBand <= greenThreshold(2);
blueMask = blueBand >= blueThreshold(1) & blueBand <= blueThreshold(2);

finalMask = redMask & greenMask & blueMask;

subplot(3, 4, 8);
imshow(redMask);
title('Red Mask');
subplot(3, 4, 9);
imshow(greenMask);
title('Green Mask');
subplot(3, 4, 10);
imshow(blueMask);
title('Blue Mask');
subplot(3, 4, 11);
imshow(finalMask);
title('Combined Mask');


msgbox('Color detection completed successfully!', 'Done');
end
