! Polybench FDTD_2D, the Fortran variant of the RAJA Performance Suite: the reference
! next to the Sverd one, with the same C interface.

subroutine fortran_polybench_fdtd_2d(nx, ny, t, tsteps, fict, ex, ey, hz) &
    bind(C, name="fortran_polybench_fdtd_2d")
  use iso_c_binding
  implicit none
  integer(c_long), value :: nx, ny, t, tsteps
  real(c_double), intent(in) :: fict(0:tsteps-1)
  real(c_double), intent(inout) :: ex(0:ny-1, 0:nx-1), ey(0:ny-1, 0:nx-1), hz(0:ny-1, 0:nx-1)
  integer(c_long) :: i, j
  do j = 0, ny - 1
    ey(j, 0) = fict(t)
  end do
  do i = 1, nx - 1
    do j = 0, ny - 1
      ey(j, i) = ey(j, i) - 0.5d0 * (hz(j, i) - hz(j, i - 1))
    end do
  end do
  do i = 0, nx - 1
    do j = 1, ny - 1
      ex(j, i) = ex(j, i) - 0.5d0 * (hz(j, i) - hz(j - 1, i))
    end do
  end do
  do i = 0, nx - 2
    do j = 0, ny - 2
      hz(j, i) = hz(j, i) - 0.7d0 * (ex(j + 1, i) - ex(j, i) + ey(j, i + 1) - ey(j, i))
    end do
  end do
end subroutine
