#' @title Steady Flight and Stall Speed
#' @description
#' This accounts for all the previous functions within the package to help calculate the proper stall speed to create a steady flight.
#' This accounts for...
#' @param fluid_density, numeric
#' @param air_speed, numeric
#' @param area, numeric
#' @param lift_coefficient, numeric
#' @param drag_coefficient, numeric
#'
#' @examples
#' Steady_Flight(1.225,26.9, 15, 1.5,0.002)
#'
#' @export
Steady_Flight <- function(fluid_density, air_speed, area, lift_coefficient, drag_coefficient){
  q <- dynamic_press(fluid_density, air_speed)
  L <- Lift_force(fluid_density, air_speed,area,lift_coefficient)
  D <- Drag_force(fluid_density, air_speed, area, drag_coefficient)
  result <- list(Dynamic_Pressure = q, Lift_Force = L, Drag_Force = D, Stall_Speed = sqrt((2*L)/(q*area*lift_coefficient)))
  class(result) <- "SteadyFlight"
  result
}
#' @title Printing the Steady Flight parameters
#' @param x is the provided object from class "steady_flight"
#' @param ... is the room for other objects being run if necessary
#' @return Invisibly returns x
#' @export
print.SteadyFlight <- function(x,...){
  cat("Steady Flight Attributes (SteadyFlight)\n")
  cat("Dynamic Pressure: ", x$Dynamic_Pressure, "%\n")
  cat("Lift Force: ", x$Lift_Force, "%\n")
  cat("Drag Force: ", x$Drag_Force, "%\n")
  cat("Stall Speed: ", x$Stall_Speed, "%\n")
  invisible(x)
}
