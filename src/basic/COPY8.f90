! Basic COPY8, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface.

subroutine fortran_basic_copy8(n, x, y) bind(C, name="fortran_basic_copy8")
  use iso_c_binding
  implicit none
  integer(c_long), value :: n
  type(c_ptr), intent(in) :: x(8), y(8)
  real(c_double), pointer, contiguous :: x0(:), x1(:), x2(:), x3(:), x4(:), x5(:), x6(:), x7(:)
  real(c_double), pointer, contiguous :: y0(:), y1(:), y2(:), y3(:), y4(:), y5(:), y6(:), y7(:)
  call c_f_pointer(x(1), x0, [n])
  call c_f_pointer(x(2), x1, [n])
  call c_f_pointer(x(3), x2, [n])
  call c_f_pointer(x(4), x3, [n])
  call c_f_pointer(x(5), x4, [n])
  call c_f_pointer(x(6), x5, [n])
  call c_f_pointer(x(7), x6, [n])
  call c_f_pointer(x(8), x7, [n])
  call c_f_pointer(y(1), y0, [n])
  call c_f_pointer(y(2), y1, [n])
  call c_f_pointer(y(3), y2, [n])
  call c_f_pointer(y(4), y3, [n])
  call c_f_pointer(y(5), y4, [n])
  call c_f_pointer(y(6), y5, [n])
  call c_f_pointer(y(7), y6, [n])
  call c_f_pointer(y(8), y7, [n])
  call copy8(n, x0, x1, x2, x3, x4, x5, x6, x7, y0, y1, y2, y3, y4, y5, y6, y7)
contains
  ! Explicit-shape dummies: the sixteen arrays do not overlap.
  subroutine copy8(n, x0, x1, x2, x3, x4, x5, x6, x7, y0, y1, y2, y3, y4, y5, y6, y7)
    integer(c_long), intent(in) :: n
    real(c_double), intent(in) :: x0(n), x1(n), x2(n), x3(n), x4(n), x5(n), x6(n), x7(n)
    real(c_double), intent(out) :: y0(n), y1(n), y2(n), y3(n), y4(n), y5(n), y6(n), y7(n)
    integer(c_long) :: i
    do i = 1, n
      y0(i) = x0(i)
      y1(i) = x1(i)
      y2(i) = x2(i)
      y3(i) = x3(i)
      y4(i) = x4(i)
      y5(i) = x5(i)
      y6(i) = x6(i)
      y7(i) = x7(i)
    end do
  end subroutine
end subroutine
