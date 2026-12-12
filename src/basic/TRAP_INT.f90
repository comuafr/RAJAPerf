! Basic TRAP_INT, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface.

function fortran_basic_trap_int(n, x0, xp, y, yp, h, init) result(sumx) bind(C, name="fortran_basic_trap_int")
  use iso_c_binding
  implicit none
  integer(c_long), value :: n
  real(c_double), value :: x0, xp, y, yp, h, init
  real(c_double) :: sumx, x
  integer(c_long) :: i
  sumx = init
  do i = 0, n - 1
    x = x0 + real(i, c_double) * h
    sumx = sumx + trap_int_func(x, y, xp, yp)
  end do
contains
  pure function trap_int_func(x, y, xp, yp) result(r)
    real(c_double), intent(in) :: x, y, xp, yp
    real(c_double) :: r, denom
    denom = (x - xp) * (x - xp) + (y - yp) * (y - yp)
    r = 1.0d0 / sqrt(denom)
  end function
end function
