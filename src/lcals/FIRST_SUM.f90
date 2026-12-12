! Lcals FIRST_SUM, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface.

subroutine fortran_lcals_first_sum(n, y, x) bind(C, name="fortran_lcals_first_sum")
  use iso_c_binding
  implicit none
  integer(c_long), value :: n
  real(c_double), intent(in) :: y(n)
  real(c_double), intent(inout) :: x(n)
  integer(c_long) :: i
  do i = 2, n
    x(i) = y(i - 1) + y(i)
  end do
end subroutine
