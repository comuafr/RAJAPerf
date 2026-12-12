! Polybench GEMM, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface. The data is row-major in C:
! the first index here is the second one of C.

subroutine fortran_polybench_gemm(ni, nj, nk, alpha, beta, a, b, c) &
    bind(C, name="fortran_polybench_gemm")
  use iso_c_binding
  implicit none
  integer(c_long), value :: ni, nj, nk
  real(c_double), value :: alpha, beta
  real(c_double), intent(in) :: a(0:nk-1, 0:ni-1), b(0:nj-1, 0:nk-1)
  real(c_double), intent(inout) :: c(0:nj-1, 0:ni-1)
  integer(c_long) :: i, j, k
  real(c_double) :: dot
  do i = 0, ni - 1
    do j = 0, nj - 1
      dot = 0.0d0
      c(j, i) = c(j, i) * beta
      do k = 0, nk - 1
        dot = dot + alpha * a(k, i) * b(j, k)
      end do
      c(j, i) = dot
    end do
  end do
end subroutine
