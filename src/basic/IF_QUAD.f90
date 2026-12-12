! Basic IF_QUAD, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface.

subroutine fortran_basic_if_quad(n, a, b, c, x1, x2) bind(C, name="fortran_basic_if_quad")
  use iso_c_binding
  implicit none
  integer(c_long), value :: n
  real(c_double), intent(in) :: a(n), b(n), c(n)
  real(c_double), intent(out) :: x1(n), x2(n)
  integer(c_long) :: i
  real(c_double) :: s
  do i = 1, n
    s = b(i) * b(i) - 4.0d0 * a(i) * c(i)
    if (s >= 0.0d0) then
      s = sqrt(s)
      x2(i) = (-b(i) + s) / (2.0d0 * a(i))
      x1(i) = (-b(i) - s) / (2.0d0 * a(i))
    else
      x2(i) = 0.0d0
      x1(i) = 0.0d0
    end if
  end do
end subroutine
