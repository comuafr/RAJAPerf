! Lcals PLANCKIAN, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface.

subroutine fortran_lcals_planckian(n, x, u, v, y, w) bind(C, name="fortran_lcals_planckian")
  use iso_c_binding
  implicit none
  integer(c_long), value :: n
  real(c_double), intent(in) :: x(n), u(n), v(n)
  real(c_double), intent(out) :: y(n), w(n)
  integer(c_long) :: i
  do i = 1, n
    y(i) = u(i) / v(i)
    w(i) = x(i) / (exp(y(i)) - 1.0d0)
  end do
end subroutine
