program vector_stats
    implicit none
    real, dimension(:), allocatable :: V
    integer :: n, i
    do
        print *, "How many readings (1 to 20)?"
        read *, n
        if (n >= 1 .and. n <= 20) exit
        print *, "Please enter a number between 1 and 20"
    end do

    allocate(V(n))

    do i = 1, ubound(V, 1)
        print *, "Reading ", i
        read *, V(i)
    end do

    print *, "minimum:", minval(V)
    print *, "maximum:", maxval(V)
    print *, "Mean:", mean_of(V)
    print *, "first maximum at:", maxloc (V, dim=1)
    
    deallocate(V)

contains
real function mean_of(x) result(average)
implicit none
    real, dimension(:), intent(in) :: x
    average = sum(x) / size(x)
end function mean_of

end program vector_stats