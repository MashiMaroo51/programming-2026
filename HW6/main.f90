program main
    use types, only: ikind, rkind
    use tools, only: carea, sarea
    use mathfun, only: add, swap
    implicit none

    integer(kind=ikind) :: x, y
    real(kind=rkind) :: r, side

    x = 3_ikind
    y = 4_ikind
    r = 3.0_rkind
    side = 4.0_rkind

    print *, "Inputs:", x, "and", y
    print *, "Sum:", add(x, y)

    call swap(x, y)
    print *, "Swapped values:", x, "and", y

    print *, "Circle area (radius 3):", carea(r)
    print *, "Square area (side 4):", sarea(side)
end program main