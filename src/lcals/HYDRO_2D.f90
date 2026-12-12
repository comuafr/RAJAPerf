! Lcals HYDRO_2D, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface.

subroutine fortran_lcals_hydro_2d(jn, kn, s, t, za, zb, zm, zp, zq, zr, zu, zv, zz, zrout, zzout) &
    bind(C, name="fortran_lcals_hydro_2d")
  use iso_c_binding
  implicit none
  integer(c_long), value :: jn, kn
  real(c_double), value :: s, t
  real(c_double), intent(inout) :: za(0:jn-1, 0:kn-1), zb(0:jn-1, 0:kn-1)
  real(c_double), intent(in) :: zm(0:jn-1, 0:kn-1), zp(0:jn-1, 0:kn-1), zq(0:jn-1, 0:kn-1)
  real(c_double), intent(in) :: zr(0:jn-1, 0:kn-1), zz(0:jn-1, 0:kn-1)
  real(c_double), intent(inout) :: zu(0:jn-1, 0:kn-1), zv(0:jn-1, 0:kn-1)
  real(c_double), intent(inout) :: zrout(0:jn-1, 0:kn-1), zzout(0:jn-1, 0:kn-1)
  integer(c_long) :: j, k
  do k = 1, kn - 2
    do j = 1, jn - 2
      za(j, k) = (zp(j - 1, k + 1) + zq(j - 1, k + 1) - zp(j - 1, k) - zq(j - 1, k)) &
                 * (zr(j, k) + zr(j - 1, k)) / (zm(j - 1, k) + zm(j - 1, k + 1))
      zb(j, k) = (zp(j - 1, k) + zq(j - 1, k) - zp(j, k) - zq(j, k)) &
                 * (zr(j, k) + zr(j, k - 1)) / (zm(j, k) + zm(j - 1, k))
    end do
  end do
  do k = 1, kn - 2
    do j = 1, jn - 2
      zu(j, k) = zu(j, k) + s * (za(j, k) * (zz(j, k) - zz(j + 1, k)) &
                                 - za(j - 1, k) * (zz(j, k) - zz(j - 1, k)) &
                                 - zb(j, k) * (zz(j, k) - zz(j, k - 1)) &
                                 + zb(j, k + 1) * (zz(j, k) - zz(j, k + 1)))
      zv(j, k) = zv(j, k) + s * (za(j, k) * (zr(j, k) - zr(j + 1, k)) &
                                 - za(j - 1, k) * (zr(j, k) - zr(j - 1, k)) &
                                 - zb(j, k) * (zr(j, k) - zr(j, k - 1)) &
                                 + zb(j, k + 1) * (zr(j, k) - zr(j, k + 1)))
    end do
  end do
  do k = 1, kn - 2
    do j = 1, jn - 2
      zrout(j, k) = zr(j, k) + t * zu(j, k)
      zzout(j, k) = zz(j, k) + t * zv(j, k)
    end do
  end do
end subroutine
