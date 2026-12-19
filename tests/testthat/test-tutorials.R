test_that("tutorials can be found", {
  skip_if(nrow(learnr2::available_tutorials(package = "think.stats")) == 0,
          "No tutorials yet")
  expect_gt(nrow(learnr2::available_tutorials(package = "think.stats")), 0)
})

# Each test skips rather than fails if no tutorials are installed yet (for
# example, while the collection is being written, or in an incomplete build).

tutorial_names <- function() {
  learnr2::available_tutorials(package = "think.stats")$name
}

tutorial_lines <- function(name) {
  dir <- system.file("tutorials", name, package = "think.stats")
  qmd <- list.files(dir, pattern = "\\.qmd$", full.names = TRUE)[1]
  readLines(qmd, warn = FALSE)
}

# A tutorial that uses a file shipped by an earlier tutorial copies it into
# data/ in its setup chunk:
#   file.copy(system.file("tutorials", "<home>", "data", "<file>",
#                         package = "think.stats"), "data")
# Rendering works on a copy of the tutorial's folder, so the copy never
# reaches the package.
shared_files <- function(lines) {
  text <- paste(lines, collapse = " ")
  m <- regmatches(text, gregexpr(
    'system\\.file\\(\\s*"tutorials",\\s*"[^"]+",\\s*"data",\\s*"[^"]+"', text
  ))[[1]]
  data.frame(
    home = sub('.*"tutorials",\\s*"([^"]+)".*', "\\1", m),
    file = sub('.*"data",\\s*"([^"]+)"$', "\\1", m)
  )
}

test_that("every tutorial directory holds a .qmd", {
  tutorials <- learnr2::available_tutorials(package = "think.stats")
  skip_if(nrow(tutorials) == 0, "No tutorials yet")
  expect_true(all(tutorials$format == "quarto"))
})

# The making-tutorials guide (§8, *Files and format*) requires each tutorial's
# .qmd file name and its download-answers filename_prefix to equal the
# directory name.
test_that("each tutorial's file name and download prefix match its directory", {
  tutorials <- learnr2::available_tutorials(package = "think.stats")
  skip_if(nrow(tutorials) == 0, "No tutorials yet")

  for (i in seq_len(nrow(tutorials))) {
    name <- tutorials$name[i]
    expect_equal(basename(tutorials$path[i]), paste0(name, ".qmd"), label = name)
    contents <- paste(readLines(tutorials$path[i], warn = FALSE), collapse = "\n")
    expect_match(contents, paste0('filename_prefix = "', name, '"'),
                 fixed = TRUE, label = name)
  }
})

# learnr2's one-call check for a content package: check_tutorial()'s static
# checks on every tutorial, a real render of each, and a check that each
# rendered page's download names this package, its version, and the tutorial.
test_that("every tutorial passes learnr2's checks", {
  testthat::skip_on_cran() # Rendering needs the Quarto CLI.
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")

  expect_no_error(learnr2::check_tutorials(
    "think.stats", render = !is.null(quarto::quarto_path())
  ))
})

# R CMD check gives a NOTE for any package path over 100 bytes, the limit for
# portable tarballs (the making-tutorials guide, §7, *A book chapter*).
test_that("every tutorial file has a portable path", {
  root <- system.file("tutorials", package = "think.stats")
  skip_if(!nzchar(root), "No tutorials installed")
  files <- list.files(root, recursive = TRUE)
  paths <- file.path("think.stats", "inst", "tutorials", files)
  long <- paths[nchar(paths, type = "bytes") > 100]
  expect_equal(long, character(0))
})

# Quarto renders a missing image as a broken link without failing, so check
# here that every image a tutorial references exists and that every file in
# its images/ directory is used.
test_that("tutorial images exist and are used", {
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")

  for (name in tutorial_names()) {
    dir <- system.file("tutorials", name, package = "think.stats")
    lines <- tutorial_lines(name)
    refs <- unlist(regmatches(lines, gregexpr("images/[^)\"' ]+", lines)))
    files <- list.files(file.path(dir, "images"))

    for (ref in refs) {
      expect_true(file.exists(file.path(dir, ref)), label = paste(name, ref))
    }
    for (file in files) {
      expect_true(paste0("images/", file) %in% refs,
                  label = paste(name, file, "is used"))
    }
  }
})

# Every tutorial credits the book's license for the sentences and figures it
# copies (the making-tutorials guide, §7, *The source's license*).
test_that("tutorials acknowledge the book's license", {
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")

  for (name in tutorial_names()) {
    expect_true(any(grepl("CC BY-NC-SA 4.0 license", tutorial_lines(name), fixed = TRUE)),
                label = paste(name, "acknowledges the book's license"))
  }
})

# Every file a tutorial names in data/ exists, every data file is named, and
# a tutorial with data has a data/README.txt saying where each file came from
# (the making-tutorials guide, §6, *Data handling*).
test_that("tutorial data files exist, are used, and are documented", {
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")

  for (name in tutorial_names()) {
    dir <- system.file("tutorials", name, package = "think.stats")
    lines <- tutorial_lines(name)
    refs <- unique(unlist(regmatches(
      lines, gregexpr("data/[A-Za-z0-9_.-]+\\.[A-Za-z0-9]+", lines)
    )))
    refs <- setdiff(refs, "data/README.txt")
    files <- setdiff(list.files(file.path(dir, "data")), "README.txt")

    # A file the tutorial's own code writes at render (a hidden chunk that
    # makes a file the student saves in an earlier exercise) is not shipped.
    written <- vapply(refs, function(ref) {
      any(grepl(paste0("(write_[a-z_]+|ggsave|saveRDS)\\(.*\"",
                       gsub(".", "\\.", ref, fixed = TRUE), "\""), lines))
    }, logical(1))
    # A file several tutorials use ships once, in the first tutorial that uses
    # it; later ones copy it in at render (see shared_files() above).
    shared <- refs %in% paste0("data/", shared_files(lines)$file)
    for (ref in refs[!written & !shared]) {
      expect_true(file.exists(file.path(dir, ref)), label = paste(name, ref))
    }
    for (file in files) {
      expect_true(paste0("data/", file) %in% refs,
                  label = paste(name, file, "is used"))
    }
    if (length(files) > 0) {
      expect_true(file.exists(file.path(dir, "data", "README.txt")),
                  label = paste(name, "documents its data"))
    }
  }
})

# A file students download is served from a tutorial's data/ directory on
# GitHub: its own, or, for a shared file, the first tutorial that uses it.
# The URL must name a tutorial and a file that is there.
test_that("every download URL points at a file in a tutorial's data/", {
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")
  prefix <- "https://github.com/learnr2-tutorials/think.stats/raw/refs/heads/main/inst/tutorials/"
  pattern <- paste0("https://[^ )`\"]*",
                    gsub(".", "\\.", "think.stats", fixed = TRUE),
                    "[^ )`\"]*/data/[^ )`\"]+")

  for (name in tutorial_names()) {
    lines <- tutorial_lines(name)
    urls <- unique(unlist(regmatches(lines, gregexpr(pattern, lines))))
    for (url in urls) {
      expect_true(startsWith(url, prefix), label = url)
      home <- sub("/.*", "", substring(url, nchar(prefix) + 1))
      file <- system.file("tutorials", home, "data", basename(url),
                          package = "think.stats")
      expect_true(nzchar(file), label = paste(url, "exists"))
    }
  }
})

# The student-information chunk at the top and the download button at the
# bottom.
test_that("tutorials have default components", {
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")

  for (name in tutorial_names()) {
    contents <- paste(tutorial_lines(name), collapse = "\n")
    expect_match(contents, "learnr2::student_info()", fixed = TRUE, label = name)
    expect_match(contents, "learnr2::download_answers_button(", fixed = TRUE, label = name)
  }
})

# A plot is submitted as a screenshot, which needs the image upload turned on:
# without it the student gets a text box and cannot answer.
test_that("screenshot questions accept an image", {
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")

  for (name in tutorial_names()) {
    text <- paste(tutorial_lines(name), collapse = "\n")
    calls <- unlist(regmatches(
      text, gregexpr("learnr2::question\\(\n.*?\n\\)\n", text, perl = TRUE)
    ))
    shots <- calls[grepl("screenshot", calls)]
    expect_true(all(grepl("allow_image = TRUE", shots, fixed = TRUE)),
                label = paste(name, "screenshot questions set allow_image"))
  }
})

# Quarto does not echo `#|` lines, so a figure size on one of our answer
# chunks gives a page the student cannot reproduce (the making-tutorials
# guide, §6, *Conventions for prompts and answers*).
test_that("answer chunks set no hidden figure size", {
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")

  for (name in tutorial_names()) {
    lines <- tutorial_lines(name)
    expect_false(any(grepl("^#\\| fig-(width|height):", lines)),
                 label = paste(name, "sets a hidden figure size"))
  }
})

test_that("a shared data file exists in the tutorial that ships it", {
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")

  for (name in tutorial_names()) {
    shared <- shared_files(tutorial_lines(name))
    for (i in seq_len(nrow(shared))) {
      file <- system.file("tutorials", shared$home[i], "data", shared$file[i],
                          package = "think.stats")
      expect_true(nzchar(file),
                  label = paste(name, "copies", shared$home[i], shared$file[i]))
    }
  }
})
