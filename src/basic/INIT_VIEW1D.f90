! Basic INIT_VIEW1D, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface.

subroutine fortran_basic_init_view1d(n, v, a) bind(C, name="fortran_basic_init_view1d")
  use iso_c_binding
  implicit none
  integer(c_long), value :: n
  real(c_double), value :: v
  real(c_double), intent(out) :: a(n)
  integer(c_long) :: i
  do i = 1, n
    a(i) = real(i, c_double) * v
  end do
end subroutine
