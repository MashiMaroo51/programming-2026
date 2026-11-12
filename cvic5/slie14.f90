program mean_fuction_demo
    implicit none
    real, dimension(4) :: V
    V = [8.0, 11.0, 9.0, 12.0]
    print*, mean_of(V)

    contains
        real function mean_of(x) result(avarage)
        implicit none
        real, dimension(:), intent(in) :: x
        avarage = sum(x) / size(x)
        end function mean_of
    end program mean_fuction_demo