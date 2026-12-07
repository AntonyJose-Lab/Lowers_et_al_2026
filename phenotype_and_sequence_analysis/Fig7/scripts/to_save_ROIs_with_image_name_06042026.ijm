//before running macro: make selection on DIC and restore on 561nm channel
ImageTitle = getTitle();
img_clean=File.nameWithoutExtension();
path = "/Users/joselab_1/Desktop/ROIs/" +  "ROIonSUM" + ImageTitle;


roiManager("Add");

roi_name = roiManager("Select", 0)

saveAs("Tiff", path);

run("Measure");


// from google results [gemini] 3. Append the image name to the results table
count = nResults;
for (i = 0; i < count; i++) {
    // Column 'Label' is standard, but you can name it 'Image Name'
    setResult("Label", i, "ROIonSUM" + ImageTitle);
}
updateResults();
roiManager("Delete");