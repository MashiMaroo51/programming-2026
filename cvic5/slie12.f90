program extreme_values_positions
    implicit none
    real, dimension(4) :: readings
    readings = [8.0, 11.0, 9.0, 12.0]
    
    print*, "maxval:", maxval(readings)
    print*, "minval:", minval(readings)
    print*, "maxloc:", maxloc(readings , dim=1)
    print*, "minloc:", minloc(readings , dim=1)
end program extreme_values_positions