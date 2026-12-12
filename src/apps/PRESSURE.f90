! Apps PRESSURE, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface.

subroutine fortran_apps_pressure(n, cls, p_cut, pmin, eosvmax, compression, e_old, vnewc, bvc, &
                                 p_new) bind(C, name="fortran_apps_pressure")
  use iso_c_binding
  implicit none
  integer(c_long), value :: n
  real(c_double), value :: cls, p_cut, pmin, eosvmax
  real(c_double), intent(in) :: compression(n), e_old(n), vnewc(n)
  real(c_double), intent(inout) :: bvc(n), p_new(n)
  integer(c_long) :: i
  do i = 1, n
    bvc(i) = cls * (compression(i) + 1.0d0)
  end do
  do i = 1, n
    p_new(i) = bvc(i) * e_old(i)
    if (abs(p_new(i)) < p_cut) p_new(i) = 0.0d0
    if (vnewc(i) >= eosvmax) p_new(i) = 0.0d0
    if (p_new(i) < pmin) p_new(i) = pmin
  end do
end subroutine
