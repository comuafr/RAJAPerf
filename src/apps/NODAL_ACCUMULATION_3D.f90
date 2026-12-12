! Apps NODAL_ACCUMULATION_3D, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface.

subroutine fortran_apps_nodal_accumulation_3d(n, nodal_len, zonal_len, jp, kp, real_zones, vol, &
                                              x) bind(C, name="fortran_apps_nodal_accumulation_3d")
  use iso_c_binding
  implicit none
  integer(c_long), value :: n, nodal_len, zonal_len, jp, kp
  integer(c_long), intent(in) :: real_zones(0:n-1)
  real(c_double), intent(in) :: vol(0:zonal_len-1)
  real(c_double), intent(inout) :: x(0:nodal_len-1)
  integer(c_long) :: ii, i
  real(c_double) :: val
  do ii = 0, n - 1
    i = real_zones(ii)
    val = 0.125d0 * vol(i)

    x(i) = x(i) + val
    x(i + 1) = x(i + 1) + val
    x(i + jp) = x(i + jp) + val
    x(i + 1 + jp) = x(i + 1 + jp) + val
    x(i + kp) = x(i + kp) + val
    x(i + 1 + kp) = x(i + 1 + kp) + val
    x(i + jp + kp) = x(i + jp + kp) + val
    x(i + 1 + jp + kp) = x(i + 1 + jp + kp) + val
  end do
end subroutine
