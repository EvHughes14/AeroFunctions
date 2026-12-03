#' @title Lift force
#' @description
#' Calculates the lift force with 4 variables: q,w,z
#' x = fluid density
#' y = air speed
#' w = area
#' z = lift coefficient
#'
#' @param x, numeric
#' @param y, numeric
#' @param w, numeric
#' @param z, numeric
#'
#' @examples
#' Lift_force(.38,500, 16, 1.1)
#'
#'
#' @export
Lift_force <- function(x,y,w,z){
  q = .5*x*(y^2)
  L = w*q*z
  paste0("The Lift Force generated from the provided variables is: ", L)
}
