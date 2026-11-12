program allocate_deallocate
    implicit none
    real, dimension(:), allocatable :: V
    integer :: n
    n = 4 |Length supplied here to make the slide fragment more runnable
    allocate(V(n))
    V = 0.0
    print*, V
    deallocate(V)
end program allocate_deallocate