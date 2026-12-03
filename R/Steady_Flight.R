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
  result <- list(Dynamic_Pressure = q, Lift_Force = L, Drag_Force = D, SteadyFlight = sqrt((2*L)/(q*area*lift_coefficient)))
  class(result) <- "SteadyFlight"
  result
}
#' @title Printing the Steady Flight parameters
#' @param x is the provided object from class "steady_flight"
#' @return lists the different aspects of the stead-flight class due to the inputed object
#' @export
print.Steady_Flight <- function(x,...){
  paste0("Steady Flight Attributes (SteadyFlight)\n")
  paste0("Dynamic Pressure: ", x$Dynamic_Pressure, "%\n")
  paste0("Lift Force: ", x$Lift_Force, "%\n")
  paste0("Drag Force: ", x$Drag_Force, "%\n")
  paste0("Stall Speed: ", x$steady_Flight, "%\n")
  invisible(x)
}
