! Polybench GEMVER, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface. The data is row-major in C:
! the first index here is the second one of C.

subroutine fortran_polybench_gemver(n, alpha, beta, a, u1, v1, u2, v2, w, x, y, z) &
    bind(C, name="fortran_polybench_gemver")
  use iso_c_binding
  implicit none
  integer(c_long), value :: n
  real(c_double), value :: alpha, beta
  real(c_double), intent(inout) :: a(0:n-1, 0:n-1)
  real(c_double), intent(in) :: u1(0:n-1), v1(0:n-1), u2(0:n-1), v2(0:n-1)
  real(c_double), intent(inout) :: w(0:n-1), x(0:n-1)
  real(c_double), intent(in) :: y(0:n-1), z(0:n-1)
  integer(c_long) :: i, j
  real(c_double) :: dot
  do i = 0, n - 1
    do j = 0, n - 1
      a(j, i) = a(j, i) + (u1(i) * v1(j) + u2(i) * v2(j))
    end do
  end do
  do i = 0, n - 1
    dot = 0.0d0
    do j = 0, n - 1
      dot = dot + beta * a(i, j) * y(j)
    end do
    x(i) = dot
  end do
  do i = 0, n - 1
    x(i) = x(i) + z(i)
  end do
  do i = 0, n - 1
    dot = w(i)
    do j = 0, n - 1
      dot = dot + alpha * a(j, i) * x(j)
    end do
    w(i) = dot
  end do
end subroutine
