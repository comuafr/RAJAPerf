! Apps VOL3D, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface.

subroutine fortran_apps_vol3d(ibegin, iend, len, jp, kp, vnormq, x, y, z, vol) &
    bind(C, name="fortran_apps_vol3d")
  use iso_c_binding
  implicit none
  integer(c_long), value :: ibegin, iend, len, jp, kp
  real(c_double), value :: vnormq
  real(c_double), intent(in) :: x(0:len-1), y(0:len-1), z(0:len-1)
  real(c_double), intent(inout) :: vol(0:len-1)
  integer(c_long) :: i, n0, n1, n2, n3, n4, n5, n6, n7
  real(c_double) :: x71, x72, x74, x30, x50, x60
  real(c_double) :: y71, y72, y74, y30, y50, y60
  real(c_double) :: z71, z72, z74, z30, z50, z60
  real(c_double) :: xps, yps, zps, cyz, czx, cxy
  do i = ibegin, iend - 1
    n0 = i
    n1 = i + 1
    n2 = i + jp
    n3 = i + 1 + jp
    n4 = i + kp
    n5 = i + 1 + kp
    n6 = i + jp + kp
    n7 = i + 1 + jp + kp

    x71 = x(n7) - x(n1)
    x72 = x(n7) - x(n2)
    x74 = x(n7) - x(n4)
    x30 = x(n3) - x(n0)
    x50 = x(n5) - x(n0)
    x60 = x(n6) - x(n0)

    y71 = y(n7) - y(n1)
    y72 = y(n7) - y(n2)
    y74 = y(n7) - y(n4)
    y30 = y(n3) - y(n0)
    y50 = y(n5) - y(n0)
    y60 = y(n6) - y(n0)

    z71 = z(n7) - z(n1)
    z72 = z(n7) - z(n2)
    z74 = z(n7) - z(n4)
    z30 = z(n3) - z(n0)
    z50 = z(n5) - z(n0)
    z60 = z(n6) - z(n0)

    xps = x71 + x60
    yps = y71 + y60
    zps = z71 + z60

    cyz = y72 * z30 - z72 * y30
    czx = z72 * x30 - x72 * z30
    cxy = x72 * y30 - y72 * x30
    vol(i) = xps * cyz + yps * czx + zps * cxy

    xps = x72 + x50
    yps = y72 + y50
    zps = z72 + z50

    cyz = y74 * z60 - z74 * y60
    czx = z74 * x60 - x74 * z60
    cxy = x74 * y60 - y74 * x60
    vol(i) = vol(i) + xps * cyz + yps * czx + zps * cxy

    xps = x74 + x30
    yps = y74 + y30
    zps = z74 + z30

    cyz = y71 * z50 - z71 * y50
    czx = z71 * x50 - x71 * z50
    cxy = x71 * y50 - y71 * x50
    vol(i) = vol(i) + xps * cyz + yps * czx + zps * cxy

    vol(i) = vol(i) * vnormq
  end do
end subroutine
