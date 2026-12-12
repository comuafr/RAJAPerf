! Lcals FIRST_DIFF, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface.

subroutine fortran_lcals_first_diff(n, y, x) bind(C, name="fortran_lcals_first_diff")
  use iso_c_binding
  implicit none
  integer(c_long), value :: n
  real(c_double), intent(in) :: y(n + 1)
  real(c_double), intent(out) :: x(n)
  integer(c_long) :: i
  do i = 1, n
    x(i) = y(i + 1) - y(i)
  end do
end subroutine
