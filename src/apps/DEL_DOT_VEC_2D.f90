! Apps DEL_DOT_VEC_2D, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface.

subroutine fortran_apps_del_dot_vec_2d(n, len, jp, ptiny, half, real_zones, x, y, xdot, ydot, &
                                       div) bind(C, name="fortran_apps_del_dot_vec_2d")
  use iso_c_binding
  implicit none
  integer(c_long), value :: n, len, jp
  real(c_double), value :: ptiny, half
  integer(c_long), intent(in) :: real_zones(0:n-1)
  real(c_double), intent(in) :: x(0:len-1), y(0:len-1), xdot(0:len-1), ydot(0:len-1)
  real(c_double), intent(inout) :: div(0:len-1)
  integer(c_long) :: ii, i, n1, n2, n3, n4
  real(c_double) :: xi, xj, yi, yj, fxi, fxj, fyi, fyj, rarea, dfxdx, dfydy, affine
  do ii = 0, n - 1
    i = real_zones(ii)
    n1 = i + 1
    n2 = i + 1 + jp
    n3 = i + jp
    n4 = i

    xi = half * (x(n1) + x(n2) - x(n3) - x(n4))
    xj = half * (x(n2) + x(n3) - x(n4) - x(n1))

    yi = half * (y(n1) + y(n2) - y(n3) - y(n4))
    yj = half * (y(n2) + y(n3) - y(n4) - y(n1))

    fxi = half * (xdot(n1) + xdot(n2) - xdot(n3) - xdot(n4))
    fxj = half * (xdot(n2) + xdot(n3) - xdot(n4) - xdot(n1))

    fyi = half * (ydot(n1) + ydot(n2) - ydot(n3) - ydot(n4))
    fyj = half * (ydot(n2) + ydot(n3) - ydot(n4) - ydot(n1))

    rarea = 1.0d0 / (xi * yj - xj * yi + ptiny)

    dfxdx = rarea * (fxi * yj - fxj * yi)

    dfydy = rarea * (fyj * xi - fyi * xj)

    affine = (ydot(n1) + ydot(n2) + ydot(n3) + ydot(n4)) / (y(n1) + y(n2) + y(n3) + y(n4))

    div(i) = dfxdx + dfydy + affine
  end do
end subroutine
