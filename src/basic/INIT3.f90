! Basic INIT3, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface.

subroutine fortran_basic_init3(n, in1, in2, out1, out2, out3) bind(C, name="fortran_basic_init3")
  use iso_c_binding
  implicit none
  integer(c_long), value :: n
  real(c_double), intent(in) :: in1(n), in2(n)
  real(c_double), intent(out) :: out1(n), out2(n), out3(n)
  integer(c_long) :: i
  real(c_double) :: v
  do i = 1, n
    v = -in1(i) - in2(i)
    out3(i) = v
    out2(i) = v
    out1(i) = v
  end do
end subroutine
