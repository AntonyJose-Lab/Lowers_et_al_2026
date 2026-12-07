// Get the current image title				
originalImageTitle = getTitle();	

//duplicate full original stack
run("Duplicate...", "duplicate");

//sum z project
run("Z Project...", "projection=[Sum Slices]");
// Save SUM project		

processedImagePath = "/Users/joselab_1/Desktop/SID-1mC_SUM_projections/"  + "SUM" + originalImageTitle;				
saveAs("Tiff", processedImagePath);

// Get the current image title				
currentImageTitle = getTitle();	

//background subtraction
run("Subtract Background...", "rolling=50");
run("Gaussian Blur...", "sigma=1");

// Save processed image under the original image name with "RC=50,gb=1" added			
processedImagePath2 = "/Users/joselab_1/Desktop/SID-1mC_background_subtracted_SUM_projections/"  + "RC=50,gb=1.tif" + currentImageTitle;				

saveAs("Tiff", processedImagePath2);