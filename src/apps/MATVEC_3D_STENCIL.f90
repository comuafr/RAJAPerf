! Apps MATVEC_3D_STENCIL, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface.

subroutine fortran_apps_matvec_3d_stencil(n, len, jp, kp, real_zones, x, &
                                          dbl, dbc, dbr, dcl, dcc, dcr, dfl, dfc, dfr, &
                                          cbl, cbc, cbr, ccl, ccc, b) &
    bind(C, name="fortran_apps_matvec_3d_stencil")
  use iso_c_binding
  implicit none
  integer(c_long), value :: n, len, jp, kp
  integer(c_long), intent(in) :: real_zones(0:n-1)
  real(c_double), intent(in) :: x(0:len-1)
  real(c_double), intent(in) :: dbl(0:len-1), dbc(0:len-1), dbr(0:len-1)
  real(c_double), intent(in) :: dcl(0:len-1), dcc(0:len-1), dcr(0:len-1)
  real(c_double), intent(in) :: dfl(0:len-1), dfc(0:len-1), dfr(0:len-1)
  real(c_double), intent(in) :: cbl(0:len-1), cbc(0:len-1), cbr(0:len-1)
  real(c_double), intent(in) :: ccl(0:len-1), ccc(0:len-1)
  real(c_double), intent(inout) :: b(0:len-1)
  integer(c_long) :: ii, i
  do ii = 0, n - 1
    i = real_zones(ii)
    b(i) = dbl(i) * x(i - kp - jp - 1) &
           + dbc(i) * x(i - kp - jp) &
           + dbr(i) * x(i - kp - jp + 1) &
           + dcl(i) * x(i - kp - 1) &
           + dcc(i) * x(i - kp) &
           + dcr(i) * x(i - kp + 1) &
           + dfl(i) * x(i - kp + jp - 1) &
           + dfc(i) * x(i - kp + jp) &
           + dfr(i) * x(i - kp + jp + 1) &
           + cbl(i) * x(i - jp - 1) &
           + cbc(i) * x(i - jp) &
           + cbr(i) * x(i - jp + 1) &
           + ccl(i) * x(i - 1) &
           + ccc(i) * x(i) &
           + ccl(i + 1) * x(i + 1) &
           + cbr(i + jp - 1) * x(i + jp - 1) &
           + cbc(i + jp) * x(i + jp) &
           + cbl(i + jp + 1) * x(i + jp + 1) &
           + dfr(i + kp - jp - 1) * x(i + kp - jp - 1) &
           + dfc(i + kp - jp) * x(i + kp - jp) &
           + dfl(i + kp - jp + 1) * x(i + kp - jp + 1) &
           + dcr(i + kp - 1) * x(i + kp - 1) &
           + dcc(i + kp) * x(i + kp) &
           + dcl(i + kp + 1) * x(i + kp + 1) &
           + dbr(i + kp + jp - 1) * x(i + kp + jp - 1) &
           + dbc(i + kp + jp) * x(i + kp + jp) &
           + dbl(i + kp + jp + 1) * x(i + kp + jp + 1)
  end do
end subroutine
