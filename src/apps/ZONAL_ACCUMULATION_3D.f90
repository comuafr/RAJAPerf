! Apps ZONAL_ACCUMULATION_3D, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface.

subroutine fortran_apps_zonal_accumulation_3d(n, nodal_len, zonal_len, jp, kp, real_zones, x, &
                                              vol) bind(C, name="fortran_apps_zonal_accumulation_3d")
  use iso_c_binding
  implicit none
  integer(c_long), value :: n, nodal_len, zonal_len, jp, kp
  integer(c_long), intent(in) :: real_zones(0:n-1)
  real(c_double), intent(in) :: x(0:nodal_len-1)
  real(c_double), intent(inout) :: vol(0:zonal_len-1)
  integer(c_long) :: ii, i
  do ii = 0, n - 1
    i = real_zones(ii)
    vol(i) = 0.125d0 * (x(i) + x(i + 1) + x(i + jp) + x(i + 1 + jp) + x(i + kp) &
                        + x(i + 1 + kp) + x(i + jp + kp) + x(i + 1 + jp + kp))
  end do
end subroutine
