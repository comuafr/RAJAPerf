! Polybench JACOBI_1D, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface.

subroutine fortran_polybench_jacobi_1d(n, a, b) bind(C, name="fortran_polybench_jacobi_1d")
  use iso_c_binding
  implicit none
  integer(c_long), value :: n
  real(c_double), intent(inout) :: a(0:n-1), b(0:n-1)
  integer(c_long) :: i
  do i = 1, n - 2
    b(i) = 0.33333d0 * (a(i - 1) + a(i) + a(i + 1))
  end do
  do i = 1, n - 2
    a(i) = 0.33333d0 * (b(i - 1) + b(i) + b(i + 1))
  end do
end subroutine
