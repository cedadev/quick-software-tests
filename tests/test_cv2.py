import cv2
import sys
import numpy as np


img = np.zeros((100, 100, 3), dtype=np.uint8)

# Draw a white rectangle
cv2.rectangle(img, (10, 10), (90, 90), (255, 255, 255), 2)

# inspect one row from the image data as a quick check
# that it worked, without having to eyeball the plot

row = img[:,50, 0]
white_pixels = np.count_nonzero(row == 255)

# check that the rectangle has been drawn - allow a bit
# of tolerance re its exact width
if (row[10:50].max() == 255 and row[50:90].max() == 255
    and 4 <= white_pixels <= 10):
    
    print("cv2 test worked")
else:
    # something going wrong - write the image data to file
    # for manual inspection
    #
    import matplotlib.pyplot as plt
    ofile = "opencv.png"
    print(f"unexpected image data - writing to file {ofile} for manual check")
    plt.imshow(cv2.cvtColor(img, cv2.COLOR_BGR2RGB))
    plt.savefig(ofile)
    print(f"cv2 test failed")
    sys.exit(1)
