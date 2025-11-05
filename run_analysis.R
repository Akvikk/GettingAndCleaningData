#!/usr/bin/env Rscript
#
# run_analysis.R
# Getting & Cleaning Data Course Project
#
# This script downloads (if necessary), unzips (if necessary), reads,
# merges, extracts mean/std features, labels activities, and produces
# a tidy dataset with the average of each variable for each activity
# and each subject. The output file is "tidy_dataset.txt".
#
# Requirements:
#  - R >= 4.0.0
#  - tidyverse (for dplyr, readr, tibble)
#
# Usage:
#  - Place this file in your project folder and run:
#      Rscript run_analysis.R
#    or in interactive R:
#      source("run_analysis.R")
#

# ---- setup ----------------------------------------------------------------
suppressPackageStartupMessages({
  if (!requireNamespace("tidyverse", quietly = TRUE)) {
    stop("Package 'tidyverse' is required. Install it with install.packages('tidyverse').")
  }
  library(tidyverse)
})

# Make the script robust to being run from different working directories:
project_folder <- "GettingAndCleaningData"    # folder created/used by script
if (!dir.exists(project_folder)) dir.create(project_folder)
old_wd <- getwd()
setwd(project_folder)
on.exit(setwd(old_wd), add = TRUE)

# ---- data download / unzip -----------------------------------------------
zip_url   <- "https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip"
zip_local <- "UCI_HAR_Dataset.zip"
data_dir  <- "UCI HAR Dataset"

if (!file.exists(zip_local) && !dir.exists(data_dir)) {
  message("Downloading dataset zip...")
  # use mode = "wb" for cross-platform binary download
  download.file(zip_url, destfile = zip_local, mode = "wb")
}

if (!dir.exists(data_dir)) {
  message("Unzipping dataset...")
  unzip(zip_local)
}

if (!dir.exists(data_dir)) stop("Expected data folder 'UCI HAR Dataset' not found after unzip.")

# ---- helper reader -------------------------------------------------------
# Read large whitespace-separated numeric file safely
read_data_file <- function(path) {
  read.table(path, header = FALSE, stringsAsFactors = FALSE)
}

# ---- read metadata -------------------------------------------------------
features_tbl <- read.table(file.path(data_dir, "features.txt"), stringsAsFactors = FALSE, col.names = c("index", "feature"))
feature_names <- features_tbl$feature

activity_labels <- read.table(file.path(data_dir, "activity_labels.txt"),
                              stringsAsFactors = FALSE, col.names = c("label", "activity"))

# ---- function to read a dataset (train or test) --------------------------
read_set <- function(set_name) {
  set_path_prefix <- file.path(data_dir, set_name)
  X_file <- file.path(set_path_prefix, paste0("X_", set_name, ".txt"))
  y_file <- file.path(set_path_prefix, paste0("y_", set_name, ".txt"))
  subj_file <- file.path(set_path_prefix, paste0("subject_", set_name, ".txt"))

  if (!file.exists(X_file)) stop("Missing file: ", X_file)
  if (!file.exists(y_file)) stop("Missing file: ", y_file)
  if (!file.exists(subj_file)) stop("Missing file: ", subj_file)

  X <- read_data_file(X_file)
  # assign column names using features vector
  if (ncol(X) != length(feature_names)) {
    # In case of mismatch, try reading with read.table specifying fill=TRUE
    warning("Number of columns in X does not match features length. Attempting safer read...")
    X <- read.table(X_file, header = FALSE, fill = TRUE, stringsAsFactors = FALSE)
  }
  colnames(X) <- feature_names

  y <- read.table(y_file, col.names = "label", stringsAsFactors = FALSE)
  subj <- read.table(subj_file, col.names = "subject", stringsAsFactors = FALSE)

  df <- bind_cols(subject = subj$subject, label = y$label, as_tibble(X))
  df
}

# ---- read train & test and combine --------------------------------------
message("Reading train and test sets...")
train_df <- read_set("train")
test_df  <- read_set("test")

combined_df <- bind_rows(train_df, test_df)

# ---- extract mean() and std() measurements --------------------------------
# Per project instructions, extract features that are exact mean() or std()
feature_keep <- grep("mean\\(\\)|std\\(\\)", feature_names, value = TRUE)

# Ensure subject and label present
subset_df <- combined_df %>%
  dplyr::select(subject, label, all_of(feature_keep))

# ---- label activity names and reorder columns -----------------------------
subset_df <- subset_df %>%
  left_join(activity_labels, by = "label") %>%
  # place 'activity' first, then 'subject', then measurements; drop 'label'
  dplyr::select(activity, subject, everything(), -label)

# ---- create tidy summary -------------------------------------------------
tidy_summary <- subset_df %>%
  group_by(activity, subject) %>%
  summarize(across(where(is.numeric), mean, na.rm = TRUE), .groups = "drop")

# ---- write output --------------------------------------------------------
output_file <- "tidy_dataset.txt"
write.table(tidy_summary, output_file, row.names = FALSE, quote = FALSE)
message("Wrote tidy dataset to: ", file.path(getwd(), output_file))
message("Tidy dataset dimensions: ", paste(dim(tidy_summary), collapse = " x "))

# Optional: print a small sanity check (first row)
message("Sanity check — first row:")
print(tidy_summary %>% slice_head(n = 1))

# End of script
