! Polybench HEAT_3D, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface.

subroutine fortran_polybench_heat_3d(n, a, b) bind(C, name="fortran_polybench_heat_3d")
  use iso_c_binding
  implicit none
  integer(c_long), value :: n
  real(c_double), intent(inout) :: a(0:n-1, 0:n-1, 0:n-1), b(0:n-1, 0:n-1, 0:n-1)
  integer(c_long) :: i, j, k
  do i = 1, n - 2
    do j = 1, n - 2
      do k = 1, n - 2
        b(k, j, i) = 0.125d0 * (a(k, j, i + 1) - 2.0d0 * a(k, j, i) + a(k, j, i - 1)) &
                     + 0.125d0 * (a(k, j + 1, i) - 2.0d0 * a(k, j, i) + a(k, j - 1, i)) &
                     + 0.125d0 * (a(k + 1, j, i) - 2.0d0 * a(k, j, i) + a(k - 1, j, i)) &
                     + a(k, j, i)
      end do
    end do
  end do
  do i = 1, n - 2
    do j = 1, n - 2
      do k = 1, n - 2
        a(k, j, i) = 0.125d0 * (b(k, j, i + 1) - 2.0d0 * b(k, j, i) + b(k, j, i - 1)) &
                     + 0.125d0 * (b(k, j + 1, i) - 2.0d0 * b(k, j, i) + b(k, j - 1, i)) &
                     + 0.125d0 * (b(k + 1, j, i) - 2.0d0 * b(k, j, i) + b(k - 1, j, i)) &
                     + b(k, j, i)
      end do
    end do
  end do
end subroutine
