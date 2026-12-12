! Apps FIR, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface.

subroutine fortran_apps_fir(n, coefflen, coeff, input, out) bind(C, name="fortran_apps_fir")
  use iso_c_binding
  implicit none
  integer(c_long), value :: n, coefflen
  real(c_double), intent(in) :: coeff(0:coefflen-1), input(0:n+coefflen-2)
  real(c_double), intent(out) :: out(0:n-1)
  integer(c_long) :: i, j
  real(c_double) :: s
  do i = 0, n - 1
    s = 0.0d0
    do j = 0, coefflen - 1
      s = s + coeff(j) * input(i + j)
    end do
    out(i) = s
  end do
end subroutine
