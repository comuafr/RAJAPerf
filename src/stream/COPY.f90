! Stream COPY, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface.

subroutine fortran_stream_copy(n, a, c) bind(C, name="fortran_stream_copy")
  use iso_c_binding
  implicit none
  integer(c_long), value :: n
  real(c_double), intent(in) :: a(n)
  real(c_double), intent(out) :: c(n)
  integer(c_long) :: i
  do i = 1, n
    c(i) = a(i)
  end do
end subroutine
