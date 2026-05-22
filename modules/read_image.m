function img = read_image(filename)
    img = imread(filename);
    if size(img,3) == 3
        img = rgb2gray(img);
    end
    img = double(img);
end
