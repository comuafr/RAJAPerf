! Basic DAXPY, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface.

subroutine fortran_basic_daxpy(n, a, x, y) bind(C, name="fortran_basic_daxpy")
  use iso_c_binding
  implicit none
  integer(c_long), value :: n
  real(c_double), value :: a
  real(c_double), intent(in) :: x(n)
  real(c_double), intent(inout) :: y(n)
  integer(c_long) :: i
  do i = 1, n
    y(i) = y(i) + a * x(i)
  end do
end subroutine
