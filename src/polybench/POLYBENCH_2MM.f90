! Polybench 2MM, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface. The data is row-major in C:
! the first index here is the second one of C.

subroutine fortran_polybench_2mm(ni, nj, nk, nl, alpha, beta, tmp, a, b, c, d) &
    bind(C, name="fortran_polybench_2mm")
  use iso_c_binding
  implicit none
  integer(c_long), value :: ni, nj, nk, nl
  real(c_double), value :: alpha, beta
  real(c_double), intent(inout) :: tmp(0:nj-1, 0:ni-1)
  real(c_double), intent(in) :: a(0:nk-1, 0:ni-1), b(0:nj-1, 0:nk-1), c(0:nl-1, 0:nj-1)
  real(c_double), intent(inout) :: d(0:nl-1, 0:ni-1)
  integer(c_long) :: i, j, k, l
  real(c_double) :: dot
  do i = 0, ni - 1
    do j = 0, nj - 1
      dot = 0.0d0
      do k = 0, nk - 1
        dot = dot + alpha * a(k, i) * b(j, k)
      end do
      tmp(j, i) = dot
    end do
  end do
  do i = 0, ni - 1
    do l = 0, nl - 1
      dot = beta
      do j = 0, nj - 1
        dot = dot + tmp(j, i) * c(l, j)
      end do
      d(l, i) = dot
    end do
  end do
end subroutine
