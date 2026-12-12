! Basic REDUCE_STRUCT, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface.

subroutine fortran_basic_reduce_struct(n, x, y, xsum, ysum, xmin, ymin, xmax, ymax) &
    bind(C, name="fortran_basic_reduce_struct")
  use iso_c_binding
  implicit none
  integer(c_long), value :: n
  real(c_double), intent(in) :: x(n), y(n)
  real(c_double), intent(inout) :: xsum, ysum, xmin, ymin, xmax, ymax
  integer(c_long) :: i
  real(c_double) :: sx, sy, lox, loy, hix, hiy
  sx = xsum
  sy = ysum
  lox = xmin
  loy = ymin
  hix = xmax
  hiy = ymax
  do i = 1, n
    sx = sx + x(i)
    lox = min(lox, x(i))
    hix = max(hix, x(i))
    sy = sy + y(i)
    loy = min(loy, y(i))
    hiy = max(hiy, y(i))
  end do
  xsum = sx
  ysum = sy
  xmin = lox
  ymin = loy
  xmax = hix
  ymax = hiy
end subroutine
