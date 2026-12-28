## Skip when a hub server cannot be reached, e.g., connection timeouts on CI.
## Errors raised by the app while the server is reachable still fail the test.
skip_if_hub_unreachable <- function(hub) {
    testthat::skip_if_not_installed("curl")
    host <- paste0(tolower(hub), ".bioconductor.org")
    url <- paste0("https://", host, "/metadata/", tolower(hub), ".sqlite3")
    handle <- curl::new_handle(nobody = TRUE, connecttimeout = 10, timeout = 20)
    status <- tryCatch(
        curl::curl_fetch_memory(url, handle = handle)[["status_code"]],
        error = function(e) NA_integer_
    )
    testthat::skip_if_not(
        identical(as.integer(status), 200L),
        paste(host, "is not reachable")
    )
}
