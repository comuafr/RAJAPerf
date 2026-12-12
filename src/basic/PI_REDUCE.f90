! Basic PI_REDUCE, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface.

function fortran_basic_pi_reduce(n, dx, init) result(pi) bind(C, name="fortran_basic_pi_reduce")
  use iso_c_binding
  implicit none
  integer(c_long), value :: n
  real(c_double), value :: dx, init
  real(c_double) :: pi, x
  integer(c_long) :: i
  pi = init
  do i = 0, n - 1
    x = (real(i, c_double) + 0.5d0) * dx
    pi = pi + dx / (1.0d0 + x * x)
  end do
end function
