! Basic REDUCE3_INT, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface.

subroutine fortran_basic_reduce3_int(n, vec, vsum, vmin, vmax) bind(C, name="fortran_basic_reduce3_int")
  use iso_c_binding
  implicit none
  integer(c_long), value :: n
  integer(c_int), intent(in) :: vec(n)
  integer(c_int), intent(inout) :: vsum, vmin, vmax
  integer(c_long) :: i
  integer(c_int) :: s, lo, hi
  s = vsum
  lo = vmin
  hi = vmax
  do i = 1, n
    s = s + vec(i)
    lo = min(lo, vec(i))
    hi = max(hi, vec(i))
  end do
  vsum = s
  vmin = lo
  vmax = hi
end subroutine
