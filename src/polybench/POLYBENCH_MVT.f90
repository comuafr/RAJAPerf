! Polybench MVT, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface. The data is row-major in C:
! the first index here is the second one of C.

subroutine fortran_polybench_mvt(n, x1, x2, y1, y2, a) bind(C, name="fortran_polybench_mvt")
  use iso_c_binding
  implicit none
  integer(c_long), value :: n
  real(c_double), intent(out) :: x1(0:n-1), x2(0:n-1)
  real(c_double), intent(in) :: y1(0:n-1), y2(0:n-1), a(0:n-1, 0:n-1)
  integer(c_long) :: i, j
  real(c_double) :: dot
  do i = 0, n - 1
    dot = 0.0d0
    do j = 0, n - 1
      dot = dot + a(j, i) * y1(j)
    end do
    x1(i) = dot
  end do
  do i = 0, n - 1
    dot = 0.0d0
    do j = 0, n - 1
      dot = dot + a(i, j) * y2(i)
    end do
    x2(i) = dot
  end do
end subroutine
