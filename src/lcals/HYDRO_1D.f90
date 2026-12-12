! Lcals HYDRO_1D, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface.

subroutine fortran_lcals_hydro_1d(n, q, r, t, y, z, x) bind(C, name="fortran_lcals_hydro_1d")
  use iso_c_binding
  implicit none
  integer(c_long), value :: n
  real(c_double), value :: q, r, t
  real(c_double), intent(in) :: y(n), z(n + 1)
  real(c_double), intent(out) :: x(n)
  integer(c_long) :: i
  do i = 1, n
    x(i) = q + y(i) * (r * z(i) + t * z(i + 1))
  end do
end subroutine
