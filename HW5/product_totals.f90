program product_table_totals
    implicit none
    integer, dimension(:,:), allocatable :: a
    integer :: rows, cols, i, j

    ! 1. Запрос и проверка количества строк (от 1 до 5)
    do
        print *, "Enter number of rows (1 to 5):"
        read *, rows
        if (rows >= 1 .and. rows <= 5) exit
        print *, "Invalid number of rows. Choose from 1 to 5."
    end do

    ! 2. Запрос и проверка количества столбцов (от 1 до 5)
    do
        print *, "Enter number of columns (1 to 5):"
        read *, cols
        if (cols >= 1 .and. cols <= 5) exit
        print *, "Invalid number of columns. Choose from 1 to 5."
    end do

    ! 3. Выделение памяти под двумерный массив
    allocate(a(rows, cols))

    ! 4. Заполнение матрицы по формуле a(i,j) = i * j
    do i = 1, ubound(a, 1)
        do j = 1, ubound(a, 2)
            a(i, j) = i * j
        end do
    end do

    ! 5. Вызов внутренней подпрограммы для печати строк и их сумм
    call print_row_totals(a)

    ! 6. Освобождение памяти
    deallocate(a)

contains

    subroutine print_row_totals(a)
        implicit none
        integer, dimension(:,:), intent(in) :: a
        integer :: i

        print *, "Row elements and row total:"
        do i = 1, ubound(a, 1)
            print *, "Row", i, ":", a(i, :), " | Sum =", sum(a(i, :))
        end do
    end subroutine print_row_totals

end program product_table_totals

!gfortran -g -Wall -Wextra -fcheck=bounds product_totals.f90 -o product_totals
!./product_totals