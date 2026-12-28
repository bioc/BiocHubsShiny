# Changes in version 1.16.0

## Bug fixes and minor improvements

* Unit tests are skipped when the `AnnotationHub` or `ExperimentHub` servers
  cannot be reached.

# Changes in version 1.14.0

## Bug fixes and minor improvements

* Selected metadata are sent to the global environment (as `ah_meta` or
  `eh_meta`) only when the app runs in an interactive R session. Otherwise,
  the app shows a notification to run it locally.

# Changes in version 1.12.0

* No significant changes.

# Changes in version 1.10.0

## Bug fixes and minor improvements

* Display a loading animation from `shinybiocloader` while the resource table
  loads, replacing the `shinytoastr` notifications.
* Vignette images are always included from local files.

# Changes in version 1.8.0

## Significant user-visible changes

* Save the table of result to a text file instead of `Rds`.
* Use a helper function to link images to the vignette from either
  online or local sources
* Add a `README.md` file 

## Bug fixes and minor improvements

* Added a clipboard icon to the shinyAce editor to allow copying the code
  to the clipboard.
* Include package anchors in documentation links
* Import `write.table` from the `utils` package
  
# Changes in version 1.6.0

* No significant changes.

# Changes in version 1.4.0

* No significant changes.

# Changes in version 1.2.0

## Bug fixes and minor improvements

* Updated the `NEWS.md` file formatting

# Changes in version 1.0.0

## New features

* Added a `NEWS.md` file to track changes to the package.
