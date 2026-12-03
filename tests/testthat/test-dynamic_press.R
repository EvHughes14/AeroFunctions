test_that("dynamic pressure formula works", {
  expect_equal(dynamic_press(0.38,250), 11875)
  expect_equal(dynamic_press(0,0),0)
  expect_equal(dynamic_press(0.29, -900),117450)
  expect_equal(dynamic_press(c(0.90, 1.89,0.7),c(800,-600,1000)),c(288000,340200,350000))
})
