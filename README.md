# Getting and Cleaning Data - Course Project

## Project Overview

This repository contains the script and output for the UCI HAR Dataset cleaning
project. The UCI HAR Dataset comes from the **Human Activity Recognition Using Smartphones Dataset (Version 1.0)**. 

The raw data come from smartphone accelerometer and gyroscope readings collected 
from 30 volunteers wearing smartphones (Samsung Galaxy S II) on their waists 
during various activities (WALKING, WALKING_UPSTAIRS, WALKING_DOWNSTAIRS, 
SITTING, STANDING, LAYING).

This project merges, labels, and summarizes the data to create a clean, tidy 
dataset with the averages of each measurement for each activity and each subject.

The main steps of the script (`run_analysis.R`) are:
1. Download and unzip the dataset (if not already present).
2. Read and merge the training and test data sets.
3. Extract only measurements of mean and standard deviation.
4. Use descriptive activity names instead of numeric codes.
5. Label all variables with descriptive names.
6. Create a final tidy dataset with the average of each variable for each 
subject and activity.


## Prerequisites

R version (>= 4.3.1) and the following packages installed:
`tidyverse_2.0.0`

The script assumes the UCI HAR Dataset directory structure is available locally,
or it will download it automatically.

## Usage

1. Clone this repository.
2. Open R or RStudio and run `source("run_analysis.R")`.
3. The script will produce a file named `tidy_dataset.txt` in your working 
directory.

## Files in this repo:

- 'README.md': this file.

- 'run_analysis.R': R script that performs data cleaning and transformation.

- 'tidy_dataset.txt': Final tidy dataset.

- 'CodeBook.md': Describes the variables, input data, and transformations used
                  in data cleaning.
                  
- 'UCI HAR Dataset': The data used for this project.

## Data Citation

Davide Anguita, Alessandro Ghio, Luca Oneto, Xavier Parra and Jorge L. Reyes-Ortiz. 
Human Activity Recognition on Smartphones using a Multiclass Hardware-Friendly Support Vector Machine. 
International Workshop of Ambient Assisted Living (IWAAL 2012). Vitoria-Gasteiz, Spain. Dec 2012.

