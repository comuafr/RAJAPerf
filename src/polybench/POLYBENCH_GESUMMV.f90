! Polybench GESUMMV, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface. The data is row-major in C:
! the first index here is the second one of C.

subroutine fortran_polybench_gesummv(n, alpha, beta, x, y, a, b) &
    bind(C, name="fortran_polybench_gesummv")
  use iso_c_binding
  implicit none
  integer(c_long), value :: n
  real(c_double), value :: alpha, beta
  real(c_double), intent(in) :: x(0:n-1)
  real(c_double), intent(out) :: y(0:n-1)
  real(c_double), intent(in) :: a(0:n-1, 0:n-1), b(0:n-1, 0:n-1)
  integer(c_long) :: i, j
  real(c_double) :: tmpdot, ydot
  do i = 0, n - 1
    tmpdot = 0.0d0
    ydot = 0.0d0
    do j = 0, n - 1
      tmpdot = tmpdot + a(j, i) * x(j)
      ydot = ydot + b(j, i) * x(j)
    end do
    y(i) = alpha * tmpdot + beta * ydot
  end do
end subroutine
