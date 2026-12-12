! Polybench JACOBI_2D, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface.

subroutine fortran_polybench_jacobi_2d(n, a, b) bind(C, name="fortran_polybench_jacobi_2d")
  use iso_c_binding
  implicit none
  integer(c_long), value :: n
  real(c_double), intent(inout) :: a(0:n-1, 0:n-1), b(0:n-1, 0:n-1)
  integer(c_long) :: i, j
  do i = 1, n - 2
    do j = 1, n - 2
      b(j, i) = 0.2d0 * (a(j, i) + a(j - 1, i) + a(j + 1, i) + a(j, i + 1) + a(j, i - 1))
    end do
  end do
  do i = 1, n - 2
    do j = 1, n - 2
      a(j, i) = 0.2d0 * (b(j, i) + b(j - 1, i) + b(j + 1, i) + b(j, i + 1) + b(j, i - 1))
    end do
  end do
end subroutine
