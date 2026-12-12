! Lcals EOS, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface.

subroutine fortran_lcals_eos(n, q, r, t, y, z, u, x) bind(C, name="fortran_lcals_eos")
  use iso_c_binding
  implicit none
  integer(c_long), value :: n
  real(c_double), value :: q, r, t
  real(c_double), intent(in) :: y(n), z(n), u(n + 6)
  real(c_double), intent(out) :: x(n)
  integer(c_long) :: i
  do i = 1, n
    x(i) = u(i) + r * (z(i) + r * y(i)) + &
           t * (u(i + 3) + r * (u(i + 2) + r * u(i + 1)) + &
                t * (u(i + 6) + q * (u(i + 5) + q * u(i + 4))))
  end do
end subroutine
