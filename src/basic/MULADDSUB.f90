! Basic MULADDSUB, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface.

subroutine fortran_basic_muladdsub(n, in1, in2, out1, out2, out3) bind(C, name="fortran_basic_muladdsub")
  use iso_c_binding
  implicit none
  integer(c_long), value :: n
  real(c_double), intent(in) :: in1(n), in2(n)
  real(c_double), intent(out) :: out1(n), out2(n), out3(n)
  integer(c_long) :: i
  do i = 1, n
    out1(i) = in1(i) * in2(i)
    out2(i) = in1(i) + in2(i)
    out3(i) = in1(i) - in2(i)
  end do
end subroutine
