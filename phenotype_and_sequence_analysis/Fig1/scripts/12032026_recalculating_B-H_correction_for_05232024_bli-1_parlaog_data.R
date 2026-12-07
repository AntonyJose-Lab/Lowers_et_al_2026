#re-calculating B-H corrected p-values for the full paralog feed data collected
#05232024
#Row Labels	Total	Sum of blistered	p-value (no adjustment)
#C08A9.3(non)	 1.1862E-06
#C08A9.3(non)chup-1(non) 	0.150473644
#C30E.14(non)		0.042209384
#C30E1.4(non)C08A9.3(non)	0.002522817
#C30E1.4(non)chup-1(non)	0.071773302
#C30E1.4(non)chup-1(non)C08A9.3(non)	0.000338039
#chup-1(non)		0.001

pvalues<-c(1.1862E-06, 0.150473644, 0.042209384, 	0.002522817, 0.071773302, 0.000338039, 0.001)

fdrs<-p.adjust(pvalues, method="BH")
print(fdrs)
#[1] 0.0000083034 0.1504736440 0.0590931376 0.0044149298 0.0837355190 0.0011831365 0.0023333333