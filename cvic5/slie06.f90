program array_bounds
    implicit none
    integer, dimension(-2:2) :: offset

    print *, "lbound:", lbound(offset, 1)
    print *, "ubound:", ubound(offset, 1)
    print *, "size:  ", size(offset, 1)
end program array_bounds