#' @title Drag Force
#' @description
#' Calculates the lift force with 4 variables: q,w,z
#' x = fluid density
#' y = air speed
#' w = area
#' z = drag coefficient
#'
#' @param x, numeric
#' @param y, numeric
#' @param w, numeric
#' @param z, numeric
#'
#' @examples
#' drag_force(0.38, 50, 900,20)
#'
#' @export
Drag_force <- function(x,y,w,z){
  q = .5*x*(y^2)
  D = w*q*z
  paste0("The drag force generated from the provided variables are: ", D)
}
