# Code Book

This code book describes the variables in the `tidy_dataset.txt`, the input data,
and the transformations performed to produce the tidy data set. For information 
on the input dataset `UCI HAR Dataset`, refer to `UCI HAR Dataset/feature_info.txt`.

## Overview

The dataset summarizes accelerometer and gyroscope measurements collected from 
the UCI HAR Dataset. The tidy dataset includes the average of each measurement 
variable for each subject and each activity.

## Data Source

Raw data files used:
- `train/X_train.txt`, `test/X_test.txt`: The measurements collected from the 
phone in the train or test sets, respectively. Each row is a vector corresponding
to the features in `features.txt`. 

- `features.txt`: List of feature names (561 variables). See `features_info.txt` 
for details.

- `train/y_train.txt`, `test/y_test.txt`: Each row identifies the activity 
performed as a number.

- `activity_labels.txt`: Links the activity performed to the number label.

- `train/subject_train.txt`, `test/subject_test.txt`: Each row identifies the 
subject who performed the activity. Range is 1 to 30. 

## Variables

Identifying variables include:
**subject**: integer, ID of the participant (1-30)
**activity**: factor, descriptive activity label:
  WALKING, 
  WALKING_UPSTAIRS, 
  WALKING_DOWNSTAIRS, 
  SITTING, 
  STANDING, 
  LAYING

Measurements:

All other columns are numeric and represent the average value of a feature that
was originally a mean or standard deviation from the smartphone's sensor signals.
All measurements are unitless, normalized values derived from the smartphone's
accelerometer and gyroscope signals.

Each variable name has the pattern:
[Domain][SignalType][Statistic]-XYZ

Domain is either t or f, indicating time or frequency domain signals 
(via Fast Fourier Transform), respectively.

SignalType is one of the following signals:

  - tBodyAcc-XYZ
  - tGravityAcc-XYZ
  - tBodyAccJerk-XYZ
  - tBodyGyro-XYZ
  - tBodyGyroJerk-XYZ
  - tBodyAccMag
  - tGravityAccMag
  - tBodyAccJerkMag
  - tBodyGyroMag
  - tBodyGyroJerkMag
  - fBodyAcc-XYZ
  - fBodyAccJerk-XYZ
  - fBodyGyro-XYZ
  - fBodyAccMag
  - fBodyBodyAccJerkMag
  - fBodyBodyGyroMag
  - fBodyBodyGyroJerkMag

Statistic is either mean() or std(), corresponding to mean value or standard deviation.

'-XYZ' is used to denote 3-axial signals in the X, Y and Z directions.

## Transformations

1. Merged the `UCI HAR Dataset/train/X_train.txt` and 
`UCI HAR Dataset/test/X_test.txt` data sets.
2. Extracted only columns containing the mean and standard deviation measurements
in their feature name.
3. Labeled the data with descriptive activity names from `activity_labels.txt` 
and the descriptive feature names.
4. Created a tidy dataset with the averages for each subject and activity.