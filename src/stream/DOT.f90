! Stream DOT, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface.

function fortran_stream_dot(n, a, b, init) result(s) bind(C, name="fortran_stream_dot")
  use iso_c_binding
  implicit none
  integer(c_long), value :: n
  real(c_double), intent(in) :: a(n), b(n)
  real(c_double), value :: init
  real(c_double) :: s
  s = init + dot_product(a, b)
end function
