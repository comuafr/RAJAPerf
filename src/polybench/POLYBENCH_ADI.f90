! Polybench ADI, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface.

subroutine fortran_polybench_adi(n, a, b, c, d, e, f, u, v, p, q) bind(C, name="fortran_polybench_adi")
  use iso_c_binding
  implicit none
  integer(c_long), value :: n
  real(c_double), value :: a, b, c, d, e, f
  real(c_double), intent(inout) :: u(0:n-1, 0:n-1), v(0:n-1, 0:n-1)
  real(c_double), intent(inout) :: p(0:n-1, 0:n-1), q(0:n-1, 0:n-1)
  integer(c_long) :: i, j, k
  do i = 1, n - 2
    v(i, 0) = 1.0d0
    p(0, i) = 0.0d0
    q(0, i) = v(i, 0)
    do j = 1, n - 2
      p(j, i) = -c / (a * p(j - 1, i) + b)
      q(j, i) = (-d * u(i - 1, j) + (1.0d0 + 2.0d0 * d) * u(i, j) - f * u(i + 1, j) &
                 - a * q(j - 1, i)) / (a * p(j - 1, i) + b)
    end do
    v(i, n - 1) = 1.0d0
    do k = n - 2, 1, -1
      v(i, k) = p(k, i) * v(i, k + 1) + q(k, i)
    end do
  end do
  do i = 1, n - 2
    u(0, i) = 1.0d0
    p(0, i) = 0.0d0
    q(0, i) = u(0, i)
    do j = 1, n - 2
      p(j, i) = -f / (d * p(j - 1, i) + e)
      q(j, i) = (-a * v(j, i - 1) + (1.0d0 + 2.0d0 * a) * v(j, i) - c * v(j, i + 1) &
                 - d * q(j - 1, i)) / (d * p(j - 1, i) + e)
    end do
    u(n - 1, i) = 1.0d0
    do k = n - 2, 1, -1
      u(k, i) = p(k, i) * u(k + 1, i) + q(k, i)
    end do
  end do
end subroutine
