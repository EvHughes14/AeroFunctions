#' @title Dynamic Pressure from fluid density and flow speed
#' @description
#' Calculates the dynamic pressure from fluid density(x) and flow speed(y)
#'
#' @param x, numeric
#' @param y, numeric
#'
#' @examples
#' dynamic_press(0.38, 250)
#'
#'@export
dynamic_press<- function(x,y){
   q = .5*x*(y^2)
   paste0("The Dynamic pressure generated from the given variables is: ", q)
}
