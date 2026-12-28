test_that("hub_data returns an AnnotationHub object", {
    skip_if_hub_unreachable("AnnotationHub")
    testServer(
        app = BiocHubsShiny::BiocHubsShiny(),
        expr = {
            session$setInputs(hub = "AnnotationHub")
            expect_true(
                is(hub_data(), "AnnotationHub")
            )
        }
    )
})

test_that("hub_data returns an ExperimentHub object", {
    skip_if_hub_unreachable("ExperimentHub")
    testServer(
        app = BiocHubsShiny::BiocHubsShiny(),
        expr = {
            session$setInputs(hub = "ExperimentHub")
            expect_true(
                is(hub_data(), "ExperimentHub")
            )
        }
    )
})
