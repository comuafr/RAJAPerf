! Polybench ATAX, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface. The data is row-major in C:
! the first index here is the second one of C.

subroutine fortran_polybench_atax(n, tmp, y, x, a) bind(C, name="fortran_polybench_atax")
  use iso_c_binding
  implicit none
  integer(c_long), value :: n
  real(c_double), intent(inout) :: tmp(0:n-1), y(0:n-1)
  real(c_double), intent(in) :: x(0:n-1), a(0:n-1, 0:n-1)
  integer(c_long) :: i, j
  real(c_double) :: dot
  do i = 0, n - 1
    y(i) = 0.0d0
    dot = 0.0d0
    do j = 0, n - 1
      dot = dot + a(j, i) * x(j)
    end do
    tmp(i) = dot
  end do
  do j = 0, n - 1
    dot = y(j)
    do i = 0, n - 1
      dot = dot + a(j, i) * tmp(i)
    end do
    y(j) = dot
  end do
end subroutine
