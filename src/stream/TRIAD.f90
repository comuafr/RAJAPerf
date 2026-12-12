! Stream TRIAD, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface.

subroutine fortran_stream_triad(n, alpha, b, c, a) bind(C, name="fortran_stream_triad")
  use iso_c_binding
  implicit none
  integer(c_long), value :: n
  real(c_double), value :: alpha
  real(c_double), intent(in) :: b(n), c(n)
  real(c_double), intent(out) :: a(n)
  integer(c_long) :: i
  do i = 1, n
    a(i) = b(i) + alpha * c(i)
  end do
end subroutine
