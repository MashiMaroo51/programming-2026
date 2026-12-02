program readings_above_mean
    implicit none
    real, dimension(:), allocatable :: readings
    real :: avg
    integer :: n, i, count_above

    ! 1. Запрос и проверка длины вектора (от 1 до 20)
    do
        print *, "How many readings (1 to 20)?"
        read *, n
        if (n >= 1 .and. n <= 20) exit
        print *, "Invalid length. Please enter a number from 1 to 20."
    end do

    ! 2. Выделение памяти и ввод значений
    allocate(readings(n))
    do i = 1, ubound(readings, 1)
        print *, "Enter reading", i, ":"
        read *, readings(i)
    end do

    ! 3. Вычисление среднего через внутреннюю функцию
    avg = mean_of(readings)
    print *, "Mean value:", avg

    ! 4. Поиск и вывод элементов строго выше среднего
    count_above = 0
    print *, "Readings strictly above the mean (index, value):"
    do i = 1, ubound(readings, 1)
        if (readings(i) > avg) then
            print *, i, readings(i)
            count_above = count_above + 1
        end if
    end do

    print *, "Total count above mean:", count_above

    ! 5. Освобождение памяти
    deallocate(readings)

contains

    real function mean_of(x) result(average)
        implicit none
        real, dimension(:), intent(in) :: x
        average = sum(x) / size(x)
    end function mean_of

end program readings_above_mean

!gfortran -g -Wall -Wextra -fcheck=bounds above_mean.f90 -o above_mean
!./above_mean