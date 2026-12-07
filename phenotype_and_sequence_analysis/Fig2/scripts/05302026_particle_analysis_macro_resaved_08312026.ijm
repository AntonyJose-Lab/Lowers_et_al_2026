//for automated particle analysis of unc-25p::GFP cell bodies

ImageTitle = getTitle();

run("Duplicate...", " ");

setAutoThreshold("Otsu dark");

setOption("BlackBackground", true);

run("Convert to Mask");

run("Watershed"); //separates overlaping cell bodies

run("Analyze Particles...", "  show=Overlay summarize overlay");

saveAs("Tiff", "/Users/joselab_1/Desktop/08312026_nre-1_gfp_image_processing/Otsu automated/" + ImageTitle);
