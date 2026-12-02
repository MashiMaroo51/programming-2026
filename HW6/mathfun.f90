module mathfun
    use types, only: ikind
    implicit none
    private
    public :: add, swap

contains

    function add(a, b) result(res)
        implicit none
        integer(kind=ikind), intent(in) :: a, b
        integer(kind=ikind) :: res
        res = a + b
    end function add

    subroutine swap(x, y)
        implicit none
        integer(kind=ikind), intent(inout) :: x, y
        integer(kind=ikind) :: temp
        temp = x
        x = y
        y = temp
    end subroutine swap

end module mathfun