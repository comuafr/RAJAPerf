! Stream MUL, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface.

subroutine fortran_stream_mul(n, alpha, c, b) bind(C, name="fortran_stream_mul")
  use iso_c_binding
  implicit none
  integer(c_long), value :: n
  real(c_double), value :: alpha
  real(c_double), intent(in) :: c(n)
  real(c_double), intent(out) :: b(n)
  integer(c_long) :: i
  do i = 1, n
    b(i) = alpha * c(i)
  end do
end subroutine
