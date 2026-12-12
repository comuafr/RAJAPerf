! Lcals FIRST_MIN, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface.

function fortran_lcals_first_min(n, x, init, initloc) result(loc) bind(C, name="fortran_lcals_first_min")
  use iso_c_binding
  implicit none
  integer(c_long), value :: n, initloc
  real(c_double), intent(in) :: x(0:n-1)
  real(c_double), value :: init
  integer(c_long) :: loc, i
  real(c_double) :: val
  val = init
  loc = initloc
  do i = 0, n - 1
    if (x(i) < val) then
      val = x(i)
      loc = i
    end if
  end do
end function
