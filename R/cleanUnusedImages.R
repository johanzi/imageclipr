
clean_unused_images <- function() {

  # Get active RStudio document
  context <- rstudioapi::getActiveDocumentContext()

  if (context$id %in% c("#console", "#terminal")) {
    stop("Please run this addin from an R Markdown document.")
  }

  file_path <- context$path

  if (!nzchar(file_path)) {
    stop("Please save the R Markdown document first.")
  }

  file_path <- normalizePath(
    file_path,
    winslash = "/",
    mustWork = TRUE
  )

  # Images directory
  image_dir <- file.path(dirname(file_path), "images")

  if (!dir.exists(image_dir)) {
    stop("The images/ directory does not exist.")
  }

  # Read R Markdown document
  lines <- readLines(file_path, warn = FALSE, encoding = "UTF-8")

  # Extract image filenames from Markdown references
  pattern <- "^\\s*!\\[\\]\\(images/([^/\\\\)]+\\.png)\\)"

  matches <- regmatches(
    lines,
    regexec(pattern, lines, ignore.case = TRUE, perl = TRUE)
  )

  referenced_images <- unique(vapply(
    Filter(function(x) length(x) >= 2, matches),
    function(x) x[2],
    character(1)
  ))

  # List PNG files in images/
  existing_images <- list.files(
    image_dir,
    pattern = "\\.png$",
    full.names = FALSE,
    ignore.case = TRUE
  )

  # Identify unused images (case-insensitive comparison)
  unused_images <- existing_images[
    !tolower(existing_images) %in% tolower(referenced_images)
  ]

  # Nothing to clean
  if (length(unused_images) == 0) {
    rstudioapi::showMessage(
      "Clean unused images",
      "All images are referenced in the R Markdown document."
    )
    return(invisible(NULL))
  }

  # Ask for confirmation
  message <- paste(
    "The following images are not referenced in the R Markdown document:",
    "",
    paste(unused_images, collapse = "\n"),
    "",
    "Do you want to delete these images?"
  )

  confirmed <- rstudioapi::showQuestion(
    title = "Clean unused images",
    message = message,
    ok = "Delete",
    cancel = "Cancel"
  )

  if (!confirmed) {
    return(invisible(NULL))
  }

  # Delete unused images
  deleted <- file.remove(
    file.path(image_dir, unused_images)
  )

  # Report result
  rstudioapi::showMessage(
    "Clean unused images",
    paste(
      sum(deleted),
      "of",
      length(unused_images),
      "unused images deleted."
    )
  )

  invisible(unused_images[deleted])
}

