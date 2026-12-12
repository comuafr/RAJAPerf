! Lcals TRIDIAG_ELIM, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface.

subroutine fortran_lcals_tridiag_elim(n, xin, y, z, xout) bind(C, name="fortran_lcals_tridiag_elim")
  use iso_c_binding
  implicit none
  integer(c_long), value :: n
  real(c_double), intent(in) :: xin(n), y(n), z(n)
  real(c_double), intent(inout) :: xout(n)
  integer(c_long) :: i
  do i = 2, n
    xout(i) = z(i) * (y(i) - xin(i - 1))
  end do
end subroutine
