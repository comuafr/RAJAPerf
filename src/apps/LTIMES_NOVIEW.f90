! Apps LTIMES_NOVIEW, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface.

subroutine fortran_apps_ltimes_noview(num_d, num_z, num_g, num_m, elldat, psidat, phidat) &
    bind(C, name="fortran_apps_ltimes_noview")
  use iso_c_binding
  implicit none
  integer(c_long), value :: num_d, num_z, num_g, num_m
  real(c_double), intent(in) :: elldat(0:num_m-1, 0:num_d-1)
  real(c_double), intent(in) :: psidat(0:num_d-1, 0:num_g-1, 0:num_z-1)
  real(c_double), intent(inout) :: phidat(0:num_m-1, 0:num_g-1, 0:num_z-1)
  integer(c_long) :: z, g, m, d
  do z = 0, num_z - 1
    do g = 0, num_g - 1
      do m = 0, num_m - 1
        do d = 0, num_d - 1
          phidat(m, g, z) = phidat(m, g, z) + elldat(m, d) * psidat(d, g, z)
        end do
      end do
    end do
  end do
end subroutine
